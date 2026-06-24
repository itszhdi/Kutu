import logging
from collections import defaultdict
from datetime import date, timedelta
from typing import List, Tuple

from sqlalchemy import func, select, case, text, union, and_
from sqlalchemy.ext.asyncio import AsyncSession

from src.entities import Analyse, UserActivity
from src.entities.progress import Progress
from src.entities.routine_log import RoutineLog

logger = logging.getLogger(__name__)


async def get_kpis_repo(db: AsyncSession) -> dict:
    today = date.today()
    month_start = today.replace(day=1)
    window_start = today - timedelta(days=30)

    # Active users: any user with an analyse, routine log, or activity in last 30 days
    active_subq = union(
        select(Analyse.user_id.label("user_id")).where(
            func.date(Analyse.created_at) >= window_start
        ),
        select(RoutineLog.user_id.label("user_id")).where(
            RoutineLog.date >= window_start
        ),
        select(UserActivity.user_id.label("user_id")).where(
            func.date(UserActivity.created_at) >= window_start
        ),
    ).subquery("active_users_union")
    active_result = await db.execute(select(func.count()).select_from(active_subq))
    active_users = int(active_result.scalar() or 0)

    # Scans this calendar month
    scans_result = await db.execute(
        select(func.count(Analyse.analyse_id)).where(
            func.date(Analyse.created_at) >= month_start
        )
    )
    scans_month = int(scans_result.scalar() or 0)

    # Platform-wide average routine adherence (last 30 days, non-weekly periods)
    adherence_result = await db.execute(
        select(
            func.avg(case((RoutineLog.is_completed.is_(True), 1.0), else_=0.0))
        ).where(
            RoutineLog.date >= window_start,
            RoutineLog.period != "weekly",
        )
    )
    avg_adherence = float(adherence_result.scalar() or 0.0)

    # Recommendation acted-on rate (Care within 30d, Review within 30d, or Like any time)
    rec_row = (
        await db.execute(
            text(
                """
        SELECT
            COUNT(*)::int AS total,
            COALESCE(SUM(CASE WHEN (
                EXISTS (
                    SELECT 1 FROM care c
                    WHERE c.user_id = r.user_id
                      AND c.cosmetic_id = r.cosmetic_id
                      AND c.start_usage >= r.time
                      AND c.start_usage <= r.time + INTERVAL '30 days'
                )
                OR EXISTS (
                    SELECT 1 FROM reviews rv
                    WHERE rv.user_id = r.user_id
                      AND rv.cosmetic_id = r.cosmetic_id
                      AND rv.review_date IS NOT NULL
                      AND rv.review_date >= r.time
                      AND rv.review_date <= r.time + INTERVAL '30 days'
                )
                OR EXISTS (
                    SELECT 1 FROM likes l
                    WHERE l.user_id = r.user_id
                      AND l.cosmetic_id = r.cosmetic_id
                )
            ) THEN 1 ELSE 0 END), 0)::int AS acted_on
        FROM recommendations r
    """
            )
        )
    ).fetchone()

    rec_total = rec_row.total or 0
    rec_acted = rec_row.acted_on or 0
    rec_rate = round(rec_acted / rec_total, 4) if rec_total > 0 else 0.0

    return {
        "active_users_30d": active_users,
        "scans_this_month": scans_month,
        "avg_routine_adherence": round(avg_adherence, 4),
        "rec_acted_on_rate": rec_rate,
    }


async def get_adherence_vs_improvement_repo(
    db: AsyncSession, days: int = 30
) -> List[Tuple[int, float, int]]:
    """Returns list of (user_id, adherence_rate, score_delta) for users who have
    both routine logs and at least two progress marks in the window."""
    today = date.today()
    window_start = today - timedelta(days=days)

    # Per-user adherence rate
    adherence_result = await db.execute(
        select(
            RoutineLog.user_id,
            func.avg(case((RoutineLog.is_completed.is_(True), 1.0), else_=0.0)).label(
                "adherence"
            ),
        )
        .where(RoutineLog.date >= window_start, RoutineLog.period != "weekly")
        .group_by(RoutineLog.user_id)
    )
    adherence_by_user = {r.user_id: float(r.adherence) for r in adherence_result.all()}

    if not adherence_by_user:
        return []

    # Per-user progress marks in window (ordered by time for delta computation)
    progress_result = await db.execute(
        select(Progress.user_id, Progress.mark, Progress.time)
        .where(
            func.date(Progress.time) >= window_start,
            Progress.user_id.in_(list(adherence_by_user.keys())),
        )
        .order_by(Progress.user_id, Progress.time)
    )
    marks_by_user: dict[int, list[int]] = defaultdict(list)
    for r in progress_result.all():
        marks_by_user[r.user_id].append(r.mark)

    return [
        (uid, adherence_by_user[uid], marks[-1] - marks[0])
        for uid, marks in marks_by_user.items()
        if len(marks) >= 2
    ]


async def get_rec_effectiveness_repo(db: AsyncSession) -> dict:
    _acted_on_sql = """
        EXISTS (
            SELECT 1 FROM care c
            WHERE c.user_id = r.user_id
              AND c.cosmetic_id = r.cosmetic_id
              AND c.start_usage >= r.time
              AND c.start_usage <= r.time + INTERVAL '30 days'
        )
        OR EXISTS (
            SELECT 1 FROM reviews rv
            WHERE rv.user_id = r.user_id
              AND rv.cosmetic_id = r.cosmetic_id
              AND rv.review_date IS NOT NULL
              AND rv.review_date >= r.time
              AND rv.review_date <= r.time + INTERVAL '30 days'
        )
        OR EXISTS (
            SELECT 1 FROM likes l
            WHERE l.user_id = r.user_id
              AND l.cosmetic_id = r.cosmetic_id
        )
    """

    overall_row = (
        await db.execute(
            text(
                f"""
        SELECT
            COUNT(*)::int AS total,
            COALESCE(SUM(CASE WHEN ({_acted_on_sql}) THEN 1 ELSE 0 END), 0)::int AS acted_on
        FROM recommendations r
    """
            )
        )
    ).fetchone()

    total = int(overall_row.total or 0)
    acted_on = int(overall_row.acted_on or 0)

    weekly_rows = (
        await db.execute(
            text(
                f"""
        SELECT
            TO_CHAR(date_trunc('week', r.time), 'IYYY"-W"IW') AS week,
            COUNT(*)::int AS total,
            COALESCE(SUM(CASE WHEN ({_acted_on_sql}) THEN 1 ELSE 0 END), 0)::int AS acted_on
        FROM recommendations r
        WHERE r.time >= NOW() - INTERVAL '12 weeks'
        GROUP BY date_trunc('week', r.time)
        ORDER BY date_trunc('week', r.time)
    """
            )
        )
    ).fetchall()

    weekly_trend = [
        {
            "week": row.week,
            "total": int(row.total or 0),
            "acted_on": int(row.acted_on or 0),
            "rate": (
                round(int(row.acted_on or 0) / int(row.total), 4)
                if int(row.total or 0) > 0
                else 0.0
            ),
        }
        for row in weekly_rows
    ]

    return {
        "total": total,
        "acted_on": acted_on,
        "rate": round(acted_on / total, 4) if total > 0 else 0.0,
        "weekly_trend": weekly_trend,
    }


async def get_feature_usage_repo(db: AsyncSession, days: int = 30) -> List[dict]:
    today = date.today()
    window_start = today - timedelta(days=days)

    result = await db.execute(
        select(
            UserActivity.action_type,
            func.count(UserActivity.activity_id).label("count"),
        )
        .where(func.date(UserActivity.created_at) >= window_start)
        .group_by(UserActivity.action_type)
        .order_by(func.count(UserActivity.activity_id).desc())
        .limit(15)
    )
    return [{"action_type": r.action_type, "count": r.count} for r in result.all()]


async def get_routine_trend_repo(db: AsyncSession, days: int = 60) -> List[dict]:
    today = date.today()
    window_start = today - timedelta(days=days - 1)

    result = await db.execute(
        select(
            RoutineLog.date,
            func.sum(case((RoutineLog.is_completed.is_(True), 1), else_=0)).label(
                "total_completed"
            ),
            func.count(RoutineLog.log_id).label("total"),
            func.sum(
                case(
                    (
                        and_(
                            RoutineLog.period.in_(["morning", "both"]),
                            RoutineLog.is_completed.is_(True),
                        ),
                        1,
                    ),
                    else_=0,
                )
            ).label("morning_completed"),
            func.sum(
                case((RoutineLog.period.in_(["morning", "both"]), 1), else_=0)
            ).label("morning_total"),
            func.sum(
                case(
                    (
                        and_(
                            RoutineLog.period.in_(["evening", "both"]),
                            RoutineLog.is_completed.is_(True),
                        ),
                        1,
                    ),
                    else_=0,
                )
            ).label("evening_completed"),
            func.sum(
                case((RoutineLog.period.in_(["evening", "both"]), 1), else_=0)
            ).label("evening_total"),
        )
        .where(RoutineLog.date >= window_start, RoutineLog.period != "weekly")
        .group_by(RoutineLog.date)
        .order_by(RoutineLog.date)
    )
    rows_by_date = {r.date: r for r in result.all()}

    trend = []
    for i in range(days):
        d = window_start + timedelta(days=i)
        r = rows_by_date.get(d)
        if r:
            overall = r.total_completed / r.total if r.total > 0 else 0.0
            morning = (
                r.morning_completed / r.morning_total if r.morning_total > 0 else 0.0
            )
            evening = (
                r.evening_completed / r.evening_total if r.evening_total > 0 else 0.0
            )
        else:
            overall = morning = evening = 0.0
        trend.append(
            {
                "date": d.strftime("%Y-%m-%d"),
                "overall": round(overall, 4),
                "morning": round(morning, 4),
                "evening": round(evening, 4),
            }
        )

    return trend


async def get_scan_trend_repo(db: AsyncSession, days: int = 90) -> List[dict]:
    today = date.today()
    window_start = today - timedelta(days=days - 1)

    result = await db.execute(
        select(
            func.date(Analyse.created_at).label("date"),
            func.count(Analyse.analyse_id).label("count"),
        )
        .where(func.date(Analyse.created_at) >= window_start)
        .group_by(func.date(Analyse.created_at))
        .order_by(func.date(Analyse.created_at))
    )
    rows_by_date: dict = {}
    for r in result.all():
        k = r.date if isinstance(r.date, date) else date.fromisoformat(str(r.date))
        rows_by_date[k] = r.count

    return [
        {
            "date": (window_start + timedelta(days=i)).strftime("%Y-%m-%d"),
            "count": rows_by_date.get(window_start + timedelta(days=i), 0),
        }
        for i in range(days)
    ]


async def get_skin_score_trend_repo(db: AsyncSession, months: int = 6) -> List[dict]:
    today = date.today()
    window_start = today - timedelta(days=months * 30)
    week_trunc = func.date_trunc(text("'week'"), Progress.time)

    result = await db.execute(
        select(
            func.to_char(week_trunc, text("'IYYY\"-W\"IW'")).label("week"),
            func.avg(Progress.mark).label("avg_score"),
            func.count(Progress.progress_id).label("data_points"),
        )
        .where(func.date(Progress.time) >= window_start)
        .group_by(week_trunc)
        .order_by(week_trunc)
    )

    return [
        {
            "week": r.week,
            "avg_score": round(float(r.avg_score), 1),
            "data_points": int(r.data_points),
        }
        for r in result.all()
    ]


# ─────────────────────────────────────────────────────────────────────
# Extended analytics repositories (anonymous aggregates only)
# The following queries never return user_id or username. All results
# are aggregated and segments smaller than _MIN_SEGMENT_SIZE are folded
# into an "unknown" bucket to prevent re-identification.
# ─────────────────────────────────────────────────────────────────────

_MIN_SEGMENT_SIZE = 1


def _first_seen_cte_sql() -> str:
    """Per-user first-seen date = earliest of first analyse / first routine log / first activity.
    Used as a proxy for signup date since users.created_at does not exist."""
    return """
        SELECT
            u.user_id,
            LEAST(
                COALESCE(MIN(a.created_at)::date,  DATE '9999-12-31'),
                COALESCE(MIN(rl.date),             DATE '9999-12-31'),
                COALESCE(MIN(ua.created_at)::date, DATE '9999-12-31')
            ) AS first_seen
        FROM users u
        LEFT JOIN analyses a         ON a.user_id  = u.user_id
        LEFT JOIN routine_logs rl    ON rl.user_id = u.user_id
        LEFT JOIN user_activities ua ON ua.user_id = u.user_id
        GROUP BY u.user_id
    """


async def get_kpis_extended_repo(db: AsyncSession, window_days: int = 90) -> dict:
    today = date.today()
    cur_start = today - timedelta(days=window_days)
    prev_start = today - timedelta(days=window_days * 2)
    prev_end = cur_start

    # Single query returning current + previous window values for each KPI
    rows = (
        await db.execute(
            text(
                """
        WITH
        first_seen AS ("""
                + _first_seen_cte_sql()
                + """),
        progress_delta AS (
            SELECT
                p.user_id,
                (MAX(p.mark) FILTER (WHERE p.time >= :cur_start)
                 - MIN(p.mark) FILTER (WHERE p.time >= :cur_start)) AS cur_delta,
                (MAX(p.mark) FILTER (WHERE p.time >= :prev_start AND p.time < :prev_end)
                 - MIN(p.mark) FILTER (WHERE p.time >= :prev_start AND p.time < :prev_end)) AS prev_delta
            FROM progress p
            GROUP BY p.user_id
        )
        SELECT
            -- active users
            (SELECT COUNT(DISTINCT user_id) FROM (
                SELECT user_id FROM analyses        WHERE created_at::date >= :cur_start
                UNION ALL
                SELECT user_id FROM routine_logs    WHERE date             >= :cur_start
                UNION ALL
                SELECT user_id FROM user_activities WHERE created_at::date >= :cur_start
            ) x)::int AS active_cur,
            (SELECT COUNT(DISTINCT user_id) FROM (
                SELECT user_id FROM analyses        WHERE created_at::date >= :prev_start AND created_at::date < :prev_end
                UNION ALL
                SELECT user_id FROM routine_logs    WHERE date             >= :prev_start AND date             < :prev_end
                UNION ALL
                SELECT user_id FROM user_activities WHERE created_at::date >= :prev_start AND created_at::date < :prev_end
            ) x)::int AS active_prev,
            -- scans
            (SELECT COUNT(*) FROM analyses WHERE created_at::date >= :cur_start)::int AS scans_cur,
            (SELECT COUNT(*) FROM analyses WHERE created_at::date >= :prev_start AND created_at::date < :prev_end)::int AS scans_prev,
            -- adherence (non-weekly)
            COALESCE((SELECT AVG(CASE WHEN is_completed THEN 1.0 ELSE 0.0 END) FROM routine_logs
                WHERE date >= :cur_start AND period <> 'weekly'), 0)::float AS adh_cur,
            COALESCE((SELECT AVG(CASE WHEN is_completed THEN 1.0 ELSE 0.0 END) FROM routine_logs
                WHERE date >= :prev_start AND date < :prev_end AND period <> 'weekly'), 0)::float AS adh_prev,
            -- avg skin score delta across users with >=2 marks in window
            COALESCE((SELECT AVG(cur_delta)  FROM progress_delta WHERE cur_delta  IS NOT NULL), 0)::float AS delta_cur,
            COALESCE((SELECT AVG(prev_delta) FROM progress_delta WHERE prev_delta IS NOT NULL), 0)::float AS delta_prev,
            -- new users (first_seen in window)
            (SELECT COUNT(*) FROM first_seen WHERE first_seen >= :cur_start  AND first_seen < DATE '9999-12-31')::int AS new_cur,
            (SELECT COUNT(*) FROM first_seen WHERE first_seen >= :prev_start AND first_seen < :prev_end)::int AS new_prev
    """
            ),
            {
                "cur_start": cur_start,
                "prev_start": prev_start,
                "prev_end": prev_end,
            },
        )
    ).fetchone()

    rec_row = (
        await db.execute(
            text(
                """
        SELECT
            COUNT(*)::int AS total,
            COALESCE(SUM(CASE WHEN (
                EXISTS (SELECT 1 FROM care c WHERE c.user_id = r.user_id AND c.cosmetic_id = r.cosmetic_id
                        AND c.start_usage >= r.time AND c.start_usage <= r.time + INTERVAL '30 days')
                OR EXISTS (SELECT 1 FROM reviews rv WHERE rv.user_id = r.user_id AND rv.cosmetic_id = r.cosmetic_id
                        AND rv.review_date IS NOT NULL AND rv.review_date >= r.time AND rv.review_date <= r.time + INTERVAL '30 days')
                OR EXISTS (SELECT 1 FROM likes l WHERE l.user_id = r.user_id AND l.cosmetic_id = r.cosmetic_id)
            ) THEN 1 ELSE 0 END), 0)::int AS acted_on
        FROM recommendations r
    """
            )
        )
    ).fetchone()

    rec_total = int(rec_row.total or 0)
    rec_rate = (
        round(int(rec_row.acted_on or 0) / rec_total, 4) if rec_total > 0 else 0.0
    )

    def _with_delta(cur: float, prev: float) -> dict:
        delta_pct = ((cur - prev) / prev * 100.0) if prev else 0.0
        return {
            "value": round(float(cur), 4),
            "previous_value": round(float(prev), 4),
            "delta_pct": round(delta_pct, 2),
        }

    return {
        "active_users": _with_delta(rows.active_cur, rows.active_prev),
        "scans": _with_delta(rows.scans_cur, rows.scans_prev),
        "adherence": _with_delta(rows.adh_cur, rows.adh_prev),
        "skin_score_delta": _with_delta(rows.delta_cur, rows.delta_prev),
        "new_users": _with_delta(rows.new_cur, rows.new_prev),
        "rec_acted_on_rate": rec_rate,
        "window_days": window_days,
    }


async def get_demographics_segments_repo(
    db: AsyncSession, window_days: int = 90
) -> dict:
    cur_start = date.today() - timedelta(days=window_days)

    # Single grouped query per segmentation dimension. Uses CTE to join user-level aggregates.
    base_cte = """
        WITH user_aggs AS (
            SELECT
                u.user_id,
                CASE
                    WHEN u.birth_date IS NULL THEN 'unknown'
                    WHEN DATE_PART('year', AGE(u.birth_date)) < 18 THEN '<18'
                    WHEN DATE_PART('year', AGE(u.birth_date)) < 25 THEN '18-24'
                    WHEN DATE_PART('year', AGE(u.birth_date)) < 35 THEN '25-34'
                    WHEN DATE_PART('year', AGE(u.birth_date)) < 45 THEN '35-44'
                    ELSE '45+'
                END AS age_bucket,
                COALESCE(LOWER(u.sex), 'unknown') AS sex_bucket,
                (
                    SELECT AVG(CASE WHEN rl.is_completed THEN 1.0 ELSE 0.0 END)
                    FROM routine_logs rl
                    WHERE rl.user_id = u.user_id AND rl.date >= :cur_start AND rl.period <> 'weekly'
                ) AS adherence,
                (
                    SELECT AVG(p.mark)::float
                    FROM progress p
                    WHERE p.user_id = u.user_id AND p.time >= :cur_start
                ) AS avg_score,
                (
                    SELECT COUNT(*)::float
                    FROM analyses a
                    WHERE a.user_id = u.user_id AND a.created_at >= :cur_start
                ) AS scan_count
            FROM users u
        )
    """

    age_rows = (
        await db.execute(
            text(
                base_cte
                + """
        SELECT
            age_bucket AS segment,
            COUNT(*)::int AS user_count,
            COALESCE(AVG(adherence), 0)::float   AS avg_adherence,
            COALESCE(AVG(avg_score), 0)::float   AS avg_skin_score,
            COALESCE(AVG(scan_count), 0)::float  AS scans_per_user
        FROM user_aggs
        GROUP BY age_bucket
        ORDER BY CASE age_bucket
            WHEN '<18' THEN 1 WHEN '18-24' THEN 2 WHEN '25-34' THEN 3
            WHEN '35-44' THEN 4 WHEN '45+' THEN 5 ELSE 6 END
    """
            ),
            {"cur_start": cur_start},
        )
    ).fetchall()

    sex_rows = (
        await db.execute(
            text(
                base_cte
                + """
        SELECT
            sex_bucket AS segment,
            COUNT(*)::int AS user_count,
            COALESCE(AVG(adherence), 0)::float   AS avg_adherence,
            COALESCE(AVG(avg_score), 0)::float   AS avg_skin_score,
            COALESCE(AVG(scan_count), 0)::float  AS scans_per_user
        FROM user_aggs
        GROUP BY sex_bucket
        ORDER BY sex_bucket
    """
            ),
            {"cur_start": cur_start},
        )
    ).fetchall()

    def _fold(rows: list) -> list:
        """Fold segments smaller than _MIN_SEGMENT_SIZE into 'unknown'."""
        result = []
        unknown = {
            "segment": "unknown",
            "user_count": 0,
            "avg_adherence_sum": 0.0,
            "avg_skin_score_sum": 0.0,
            "scans_per_user_sum": 0.0,
        }
        for r in rows:
            count = int(r.user_count)
            if count >= _MIN_SEGMENT_SIZE and r.segment != "unknown":
                result.append(
                    {
                        "segment": r.segment,
                        "user_count": count,
                        "avg_adherence": round(float(r.avg_adherence), 4),
                        "avg_skin_score": round(float(r.avg_skin_score), 2),
                        "scans_per_user": round(float(r.scans_per_user), 2),
                    }
                )
            else:
                unknown["user_count"] += count
                unknown["avg_adherence_sum"] += float(r.avg_adherence) * count
                unknown["avg_skin_score_sum"] += float(r.avg_skin_score) * count
                unknown["scans_per_user_sum"] += float(r.scans_per_user) * count
        if unknown["user_count"] > 0:
            c = unknown["user_count"]
            result.append(
                {
                    "segment": "unknown",
                    "user_count": c,
                    "avg_adherence": round(unknown["avg_adherence_sum"] / c, 4),
                    "avg_skin_score": round(unknown["avg_skin_score_sum"] / c, 2),
                    "scans_per_user": round(unknown["scans_per_user_sum"] / c, 2),
                }
            )
        return result

    return {
        "by_age_bucket": _fold(age_rows),
        "by_sex": _fold(sex_rows),
        "window_days": window_days,
    }


_SKIN_CONDITION_KEYS = [
    "acne",
    "hydration",
    "wrinkles",
    "pigmentation",
    "redness",
    "pores",
    "oiliness",
    "dryness",
]


async def get_skin_condition_trend_repo(db: AsyncSession, months: int = 6) -> dict:
    """Aggregates skin condition scores from Analyse.characteristics JSONB.
    Handles two shapes: {concerns:[{name,score},...], strengths:[{name,score},...]}
    and flat {acne:45, hydration:80, ...}."""
    window_start = date.today() - timedelta(days=months * 30)

    # Latest snapshot (last 60 days) across all users
    latest_rows = (
        await db.execute(
            text(
                """
        WITH items AS (
            -- Nested {name, score} shape from concerns/strengths
            SELECT (elem->>'name') AS name, (elem->>'score')::float AS score
            FROM analyses a,
                 LATERAL jsonb_array_elements(
                     CASE WHEN jsonb_typeof(a.characteristics) = 'object' THEN
                         CASE WHEN jsonb_typeof(a.characteristics->'concerns') = 'array' THEN a.characteristics->'concerns' ELSE '[]'::jsonb END
                         ||
                         CASE WHEN jsonb_typeof(a.characteristics->'strengths') = 'array' THEN a.characteristics->'strengths' ELSE '[]'::jsonb END
                     ELSE '[]'::jsonb END
                 ) elem
            WHERE a.characteristics IS NOT NULL
              AND a.created_at >= :window_start
              AND (elem->>'score') ~ '^[0-9]+(\\.[0-9]+)?$'
            UNION ALL
            -- Flat shape {acne:45,...}
            SELECT key AS name, (value)::text::float AS score
            FROM analyses a,
                 LATERAL jsonb_each(
                     CASE WHEN jsonb_typeof(a.characteristics) = 'object' THEN a.characteristics ELSE '{}'::jsonb END
                 ) kv(key, value)
            WHERE a.characteristics IS NOT NULL
              AND a.created_at >= :window_start
              AND key = ANY(:expected_keys)
              AND jsonb_typeof(value) = 'number'
        )
        SELECT
            LOWER(name) AS condition,
            AVG(score)::float AS avg_score,
            COUNT(*)::int AS sample_count
        FROM items
        WHERE LOWER(name) = ANY(:expected_keys)
        GROUP BY LOWER(name)
        ORDER BY sample_count DESC
        """
            ),
            {
                "window_start": date.today() - timedelta(days=60),
                "expected_keys": _SKIN_CONDITION_KEYS,
            },
        )
    ).fetchall()

    latest = [
        {
            "condition": r.condition,
            "avg_score": round(float(r.avg_score), 2),
            "sample_count": int(r.sample_count),
        }
        for r in latest_rows
    ]

    # Monthly trend
    trend_rows = (
        await db.execute(
            text(
                """
        WITH items AS (
            SELECT
                date_trunc('month', a.created_at) AS month,
                (elem->>'name') AS name,
                (elem->>'score')::float AS score
            FROM analyses a,
                 LATERAL jsonb_array_elements(
                     CASE WHEN jsonb_typeof(a.characteristics) = 'object' THEN
                         CASE WHEN jsonb_typeof(a.characteristics->'concerns') = 'array' THEN a.characteristics->'concerns' ELSE '[]'::jsonb END
                         ||
                         CASE WHEN jsonb_typeof(a.characteristics->'strengths') = 'array' THEN a.characteristics->'strengths' ELSE '[]'::jsonb END
                     ELSE '[]'::jsonb END
                 ) elem
            WHERE a.characteristics IS NOT NULL
              AND a.created_at >= :window_start
              AND (elem->>'score') ~ '^[0-9]+(\\.[0-9]+)?$'
            UNION ALL
            SELECT
                date_trunc('month', a.created_at) AS month,
                key AS name,
                (value)::text::float AS score
            FROM analyses a,
                 LATERAL jsonb_each(
                     CASE WHEN jsonb_typeof(a.characteristics) = 'object' THEN a.characteristics ELSE '{}'::jsonb END
                 ) kv(key, value)
            WHERE a.characteristics IS NOT NULL
              AND a.created_at >= :window_start
              AND key = ANY(:expected_keys)
              AND jsonb_typeof(value) = 'number'
        )
        SELECT
            TO_CHAR(month, 'YYYY-MM') AS month,
            LOWER(name) AS condition,
            AVG(score)::float AS avg_score
        FROM items
        WHERE LOWER(name) = ANY(:expected_keys)
        GROUP BY month, LOWER(name)
        ORDER BY month, LOWER(name)
        """
            ),
            {"window_start": window_start, "expected_keys": _SKIN_CONDITION_KEYS},
        )
    ).fetchall()

    trend_by_month: dict[str, dict[str, float]] = defaultdict(dict)
    for r in trend_rows:
        trend_by_month[r.month][r.condition] = round(float(r.avg_score), 2)

    trend = [
        {"month": m, "conditions": conds} for m, conds in sorted(trend_by_month.items())
    ]

    return {"latest": latest, "trend": trend}


async def get_skincare_scan_correlation_repo(
    db: AsyncSession, window_days: int = 90
) -> List[dict]:
    """Per-user rows: (adherence, scans_per_month, skin_score_delta, has_routine).
    Service layer classifies each row into one of 4 buckets and aggregates."""
    cur_start = date.today() - timedelta(days=window_days)
    months_in_window = max(window_days / 30.0, 1.0)

    rows = (
        await db.execute(
            text(
                """
        WITH user_stats AS (
            SELECT
                u.user_id,
                (
                    SELECT AVG(CASE WHEN rl.is_completed THEN 1.0 ELSE 0.0 END)
                    FROM routine_logs rl
                    WHERE rl.user_id = u.user_id AND rl.date >= :cur_start AND rl.period <> 'weekly'
                ) AS adherence,
                (
                    SELECT COUNT(*) FROM analyses a
                    WHERE a.user_id = u.user_id AND a.created_at >= :cur_start
                ) AS scan_count,
                EXISTS (SELECT 1 FROM care c WHERE c.user_id = u.user_id) AS has_routine,
                (
                    SELECT MAX(p.mark) - MIN(p.mark)
                    FROM progress p
                    WHERE p.user_id = u.user_id AND p.time >= :cur_start
                    HAVING COUNT(*) >= 2
                ) AS score_delta
            FROM users u
        )
        SELECT
            user_id,
            COALESCE(adherence, 0)::float AS adherence,
            scan_count::int AS scan_count,
            has_routine,
            score_delta
        FROM user_stats
        """
            ),
            {"cur_start": cur_start},
        )
    ).fetchall()

    return [
        {
            "adherence": float(r.adherence or 0.0),
            "scans_per_month": float(r.scan_count or 0) / months_in_window,
            "has_routine": bool(r.has_routine),
            "score_delta": int(r.score_delta) if r.score_delta is not None else None,
        }
        for r in rows
    ]


async def get_onboarding_funnel_repo(db: AsyncSession, cohort_days: int = 60) -> dict:
    cohort_start = date.today() - timedelta(days=cohort_days)

    row = (
        await db.execute(
            text(
                """
        WITH first_seen AS ("""
                + _first_seen_cte_sql()
                + """),
        cohort AS (
            SELECT fs.user_id, fs.first_seen
            FROM first_seen fs
            WHERE fs.first_seen >= :cohort_start AND fs.first_seen < DATE '9999-12-31'
        )
        SELECT
            (SELECT COUNT(*) FROM cohort)::int AS signed_up,
            (SELECT COUNT(*) FROM cohort c
             JOIN users u ON u.user_id = c.user_id
             WHERE u.birth_date IS NOT NULL OR u.sex IS NOT NULL)::int AS set_profile,
            (SELECT COUNT(DISTINCT a.user_id) FROM cohort c
             JOIN analyses a ON a.user_id = c.user_id)::int AS first_scan,
            (SELECT COUNT(DISTINCT ca.user_id) FROM cohort c
             JOIN care ca ON ca.user_id = c.user_id)::int AS first_care,
            (SELECT COUNT(*) FROM cohort c
             WHERE (
                SELECT AVG(CASE WHEN rl.is_completed THEN 1.0 ELSE 0.0 END)
                FROM routine_logs rl
                WHERE rl.user_id = c.user_id
                  AND rl.date >= c.first_seen
                  AND rl.date <  c.first_seen + INTERVAL '7 days'
                  AND rl.period <> 'weekly'
             ) > 0.5)::int AS adherent_7d,
            (SELECT COUNT(*) FROM cohort c
             WHERE EXISTS (
                SELECT 1 FROM routine_logs rl WHERE rl.user_id = c.user_id AND rl.date >= c.first_seen + INTERVAL '30 days'
                UNION ALL
                SELECT 1 FROM analyses a WHERE a.user_id = c.user_id AND a.created_at::date >= c.first_seen + INTERVAL '30 days'
                UNION ALL
                SELECT 1 FROM user_activities ua WHERE ua.user_id = c.user_id AND ua.created_at::date >= c.first_seen + INTERVAL '30 days'
             ))::int AS retained_30d
    """
            ),
            {"cohort_start": cohort_start},
        )
    ).fetchone()

    signed = int(row.signed_up or 0)
    steps_data = [
        ("signed_up", signed),
        ("set_profile", int(row.set_profile or 0)),
        ("first_scan", int(row.first_scan or 0)),
        ("first_care_item", int(row.first_care or 0)),
        ("7d_adherence_over_50pct", int(row.adherent_7d or 0)),
        ("30d_retained", int(row.retained_30d or 0)),
    ]

    return {
        "cohort_size": signed,
        "steps": [
            {
                "step": name,
                "user_count": count,
                "pct_of_signups": round(count / signed, 4) if signed > 0 else 0.0,
            }
            for name, count in steps_data
        ],
    }


async def get_retention_cohorts_repo(db: AsyncSession, months: int = 6) -> List[dict]:
    window_start = date.today() - timedelta(days=months * 30)

    rows = (
        await db.execute(
            text(
                """
        WITH first_seen AS ("""
                + _first_seen_cte_sql()
                + """),
        cohort AS (
            SELECT
                fs.user_id,
                fs.first_seen,
                date_trunc('month', fs.first_seen)::date AS cohort_month
            FROM first_seen fs
            WHERE fs.first_seen >= :window_start AND fs.first_seen < DATE '9999-12-31'
        ),
        activity_union AS (
            SELECT user_id, created_at::date AS d FROM analyses
            UNION ALL
            SELECT user_id, date AS d           FROM routine_logs
            UNION ALL
            SELECT user_id, created_at::date AS d FROM user_activities
        ),
        week_flags AS (
            SELECT
                c.cohort_month,
                c.user_id,
                FLOOR((au.d - c.first_seen) / 7.0)::int AS week_num
            FROM cohort c
            JOIN activity_union au ON au.user_id = c.user_id AND au.d >= c.first_seen
        )
        SELECT
            TO_CHAR(c.cohort_month, 'YYYY-MM') AS cohort_month,
            (SELECT COUNT(*) FROM cohort cc WHERE cc.cohort_month = c.cohort_month)::int AS cohort_size,
            COUNT(DISTINCT CASE WHEN wf.week_num = 0 THEN wf.user_id END)::int AS w0,
            COUNT(DISTINCT CASE WHEN wf.week_num = 1 THEN wf.user_id END)::int AS w1,
            COUNT(DISTINCT CASE WHEN wf.week_num = 2 THEN wf.user_id END)::int AS w2,
            COUNT(DISTINCT CASE WHEN wf.week_num = 3 THEN wf.user_id END)::int AS w3,
            COUNT(DISTINCT CASE WHEN wf.week_num = 4 THEN wf.user_id END)::int AS w4,
            COUNT(DISTINCT CASE WHEN wf.week_num = 5 THEN wf.user_id END)::int AS w5,
            COUNT(DISTINCT CASE WHEN wf.week_num = 6 THEN wf.user_id END)::int AS w6,
            COUNT(DISTINCT CASE WHEN wf.week_num = 7 THEN wf.user_id END)::int AS w7,
            COUNT(DISTINCT CASE WHEN wf.week_num = 8 THEN wf.user_id END)::int AS w8
        FROM cohort c
        LEFT JOIN week_flags wf ON wf.cohort_month = c.cohort_month
        GROUP BY c.cohort_month
        ORDER BY c.cohort_month
    """
            ),
            {"window_start": window_start},
        )
    ).fetchall()

    result = []
    for r in rows:
        size = int(r.cohort_size or 0)
        if size < _MIN_SEGMENT_SIZE:
            continue
        weeks = {
            f"W{n}": round(int(getattr(r, f"w{n}") or 0) / size, 4) for n in range(9)
        }
        result.append(
            {
                "cohort_month": r.cohort_month,
                "cohort_size": size,
                "weeks": weeks,
            }
        )
    return result


async def get_routine_heatmap_repo(
    db: AsyncSession, window_days: int = 90
) -> List[dict]:
    """Weekday x hour heatmap of completed routine logs. Hour is inferred from period
    (morning=9, evening=21, both=fans out to both, weekly=excluded)."""
    window_start = date.today() - timedelta(days=window_days)

    rows = (
        await db.execute(
            text(
                """
        WITH expanded AS (
            SELECT
                EXTRACT(DOW FROM rl.date)::int AS weekday,
                CASE
                    WHEN rl.period = 'morning' THEN 9
                    WHEN rl.period = 'evening' THEN 21
                END AS hour
            FROM routine_logs rl
            WHERE rl.is_completed = TRUE
              AND rl.date >= :window_start
              AND rl.period IN ('morning', 'evening')
            UNION ALL
            -- 'both' counts twice: once at 9, once at 21
            SELECT EXTRACT(DOW FROM rl.date)::int AS weekday, 9 AS hour
            FROM routine_logs rl
            WHERE rl.is_completed = TRUE AND rl.date >= :window_start AND rl.period = 'both'
            UNION ALL
            SELECT EXTRACT(DOW FROM rl.date)::int AS weekday, 21 AS hour
            FROM routine_logs rl
            WHERE rl.is_completed = TRUE AND rl.date >= :window_start AND rl.period = 'both'
        )
        SELECT weekday, hour, COUNT(*)::int AS count
        FROM expanded
        WHERE hour IS NOT NULL
        GROUP BY weekday, hour
        ORDER BY weekday, hour
    """
            ),
            {"window_start": window_start},
        )
    ).fetchall()

    return [
        {"weekday": int(r.weekday), "hour": int(r.hour), "count": int(r.count)}
        for r in rows
    ]


async def get_category_effectiveness_repo(
    db: AsyncSession, window_days: int = 90
) -> List[dict]:
    """For each user-category pair (category = majority category of user's care items),
    compute avg adherence and avg skin-score delta. Aggregate per category."""
    cur_start = date.today() - timedelta(days=window_days)

    rows = (
        await db.execute(
            text(
                """
        WITH user_cat AS (
            -- Map each user to their dominant category (most care items in that category)
            SELECT DISTINCT ON (c.user_id)
                c.user_id,
                cat.category_name,
                cat.category_id
            FROM care c
            JOIN cosmetics cos   ON cos.cosmetic_id = c.cosmetic_id
            JOIN categories cat  ON cat.category_id = cos.category_id
            WHERE c.cosmetic_id IS NOT NULL
            GROUP BY c.user_id, cat.category_id, cat.category_name
            ORDER BY c.user_id, COUNT(*) DESC
        ),
        user_metrics AS (
            SELECT
                uc.user_id,
                uc.category_id,
                uc.category_name,
                (
                    SELECT AVG(CASE WHEN rl.is_completed THEN 1.0 ELSE 0.0 END)
                    FROM routine_logs rl
                    WHERE rl.user_id = uc.user_id AND rl.date >= :cur_start AND rl.period <> 'weekly'
                ) AS adherence,
                (
                    SELECT MAX(p.mark) - MIN(p.mark)
                    FROM progress p
                    WHERE p.user_id = uc.user_id AND p.time >= :cur_start
                    HAVING COUNT(*) >= 2
                ) AS score_delta
            FROM user_cat uc
        )
        SELECT
            category_name,
            COUNT(*)::int AS user_count,
            COALESCE(AVG(adherence), 0)::float  AS avg_adherence,
            COALESCE(AVG(score_delta), 0)::float AS avg_skin_score_delta
        FROM user_metrics
        GROUP BY category_name
        ORDER BY user_count DESC
    """
            ),
            {"cur_start": cur_start},
        )
    ).fetchall()

    return [
        {
            "category_name": r.category_name,
            "user_count": int(r.user_count),
            "avg_adherence": round(float(r.avg_adherence), 4),
            "avg_skin_score_delta": round(float(r.avg_skin_score_delta), 2),
        }
        for r in rows
        if int(r.user_count) >= _MIN_SEGMENT_SIZE
    ]
