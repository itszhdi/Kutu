import { useState, useEffect } from 'react';
import { adminService } from '../api/adminService';

function _buildDailyTrend(days, base, variance) {
    const out =[];
    for (let i = days - 1; i >= 0; i--) {
        const d = new Date();
        d.setDate(d.getDate() - i);
        const jitter = (Math.random() - 0.5) * variance * 2;
        out.push({
            date: d.toISOString().slice(0, 10),
            overall: Math.min(1, Math.max(0, parseFloat((base + jitter).toFixed(3)))),
            morning: Math.min(1, Math.max(0, parseFloat((base + 0.04 + jitter).toFixed(3)))),
            evening: Math.min(1, Math.max(0, parseFloat((base - 0.03 + jitter).toFixed(3)))),
        });
    }
    return out;
}

function _buildDailyScanTrend(days, base, variance) {
    const out =[];
    for (let i = days - 1; i >= 0; i--) {
        const d = new Date();
        d.setDate(d.getDate() - i);
        const jitter = (Math.random() - 0.5) * variance * 2;
        out.push({
            date: d.toISOString().slice(0, 10),
            count: Math.max(0, Math.round(base + jitter)),
        });
    }
    return out;
}

const DEMO_DATA = {
    kpisExtended: {
        active_users:      { value: 24, previous_value: 18, delta_pct: 33.3 },
        scans:             { value: 56, previous_value: 41, delta_pct: 36.5 },
        adherence:         { value: 0.67, previous_value: 0.61, delta_pct:  9.8 },
        skin_score_delta:  { value: 7.4,  previous_value: 4.1,  delta_pct: 80.5 },
        new_users:         { value: 6,    previous_value: 4,    delta_pct: 50.0 },
        rec_acted_on_rate: 0.42,
        window_days: 180, // Demo mode activates on 6 months (180 days)
    },
    demographics: {
        by_age_bucket:[
            { segment: '<18',      user_count: 2,  avg_adherence: 0.55, avg_skin_score: 68.2, scans_per_user: 2.1 },
            { segment: '18-24',    user_count: 8,  avg_adherence: 0.71, avg_skin_score: 72.4, scans_per_user: 3.8 },
            { segment: '25-34',    user_count: 9,  avg_adherence: 0.74, avg_skin_score: 71.1, scans_per_user: 4.2 },
            { segment: '35-44',    user_count: 4,  avg_adherence: 0.68, avg_skin_score: 67.9, scans_per_user: 3.1 },
            { segment: '45+',      user_count: 1,  avg_adherence: 0.59, avg_skin_score: 64.3, scans_per_user: 2.4 },
        ], // Total users = 24
        by_sex:[
            { segment: 'female',        user_count: 18, avg_adherence: 0.73, avg_skin_score: 71.2, scans_per_user: 3.9 },
            { segment: 'male',          user_count: 5,  avg_adherence: 0.61, avg_skin_score: 69.8, scans_per_user: 2.8 },
            { segment: 'other/unknown', user_count: 1,  avg_adherence: 0.65, avg_skin_score: 70.1, scans_per_user: 3.2 },
        ], // Total users = 24
        window_days: 180,
    },
    skinConditions: {
        latest:[
            { condition: 'hydration',    avg_score: 71.4, sample_count: 56 },
            { condition: 'acne',         avg_score: 38.2, sample_count: 56 },
            { condition: 'wrinkles',     avg_score: 29.7, sample_count: 56 },
            { condition: 'pigmentation', avg_score: 33.1, sample_count: 56 },
            { condition: 'redness',      avg_score: 41.8, sample_count: 56 },
            { condition: 'pores',        avg_score: 44.6, sample_count: 56 },
        ],
        trend:[
            { month: '2025-11', conditions: { hydration: 64.2, acne: 44.1, wrinkles: 31.2, pigmentation: 36.4, redness: 45.2, pores: 47.8 } },
            { month: '2025-12', conditions: { hydration: 65.8, acne: 42.7, wrinkles: 30.9, pigmentation: 35.8, redness: 44.1, pores: 46.9 } },
            { month: '2026-01', conditions: { hydration: 67.1, acne: 41.3, wrinkles: 30.6, pigmentation: 34.9, redness: 43.7, pores: 46.2 } },
            { month: '2026-02', conditions: { hydration: 68.4, acne: 39.8, wrinkles: 30.2, pigmentation: 34.2, redness: 43.1, pores: 45.6 } },
            { month: '2026-03', conditions: { hydration: 69.9, acne: 38.9, wrinkles: 29.9, pigmentation: 33.8, redness: 42.4, pores: 45.1 } },
            { month: '2026-04', conditions: { hydration: 71.4, acne: 38.2, wrinkles: 29.7, pigmentation: 33.1, redness: 41.8, pores: 44.6 } },
        ],
    },
    correlation: {
        buckets:[
            { bucket: 'no-routine',            user_count: 4, avg_adherence: 0.00, avg_skin_score_delta: -1.2, avg_scans_per_month: 0.0 },
            { bucket: 'routine-no-scans',      user_count: 5, avg_adherence: 0.58, avg_skin_score_delta:  2.4, avg_scans_per_month: 0.0 },
            { bucket: 'routine-few-scans',     user_count: 9, avg_adherence: 0.68, avg_skin_score_delta:  5.8, avg_scans_per_month: 1.7 },
            { bucket: 'routine-regular-scans', user_count: 6, avg_adherence: 0.79, avg_skin_score_delta: 12.3, avg_scans_per_month: 4.8 },
        ], // Total users = 24
        window_days: 180,
    },
    funnel: {
        cohort_size: 30,
        steps:[
            { step: 'signed_up',           user_count: 30, pct_of_signups: 100.0 },
            { step: 'set_profile',         user_count: 28, pct_of_signups:  93.3 },
            { step: 'first_scan',          user_count: 25, pct_of_signups:  83.3 },
            { step: 'first_care_item',     user_count: 22, pct_of_signups:  73.3 },
            { step: '7d_adherence_>50pct', user_count: 18, pct_of_signups:  60.0 },
            { step: '30d_retained',        user_count: 15, pct_of_signups:  50.0 },
        ],
    },
    retention: {
        rows:[
            { cohort_month: '2025-11', cohort_size: 4, weeks: { W0:1.00, W1:0.75, W2:0.75, W3:0.50, W4:0.50, W5:0.50, W6:0.25, W7:0.25, W8:0.25 } },
            { cohort_month: '2025-12', cohort_size: 6, weeks: { W0:1.00, W1:0.83, W2:0.66, W3:0.50, W4:0.50, W5:0.50, W6:0.33, W7:0.33, W8:null  } },
            { cohort_month: '2026-01', cohort_size: 8, weeks: { W0:1.00, W1:0.87, W2:0.75, W3:0.62, W4:0.50, W5:0.50, W6:0.50, W7:null,  W8:null  } },
            { cohort_month: '2026-02', cohort_size: 7, weeks: { W0:1.00, W1:0.85, W2:0.71, W3:0.57, W4:0.42, W5:0.42, W6:null,  W7:null,  W8:null  } },
            { cohort_month: '2026-03', cohort_size: 5, weeks: { W0:1.00, W1:0.80, W2:0.60, W3:0.60, W4:0.40, W5:null,  W6:null,  W7:null,  W8:null  } },
        ],
    },
    heatmap:[
        // Оставили те же ячейки, но значения уменьшены до 1-8 
        { weekday: 0, hour: 9,  count: 1 }, { weekday: 1, hour: 9,  count: 6 },
        { weekday: 2, hour: 9,  count: 5 }, { weekday: 3, hour: 9,  count: 5 },
        { weekday: 4, hour: 9,  count: 4 }, { weekday: 5, hour: 9,  count: 3 },
        { weekday: 6, hour: 9,  count: 2 },
        { weekday: 0, hour: 21, count: 2 }, { weekday: 1, hour: 21, count: 8 },
        { weekday: 2, hour: 21, count: 7 }, { weekday: 3, hour: 21, count: 7 },
        { weekday: 4, hour: 21, count: 8 }, { weekday: 5, hour: 21, count: 6 },
        { weekday: 6, hour: 21, count: 3 },
    ],
    categoryEffectiveness:[
        { category_name: 'Moisturizers', user_count: 14, avg_adherence: 0.78, avg_skin_score_delta:  8.2 },
        { category_name: 'Cleansers',    user_count: 12, avg_adherence: 0.72, avg_skin_score_delta:  6.4 },
        { category_name: 'Serums',       user_count: 9,  avg_adherence: 0.74, avg_skin_score_delta:  9.8 },
        { category_name: 'Sunscreens',   user_count: 8,  avg_adherence: 0.61, avg_skin_score_delta:  7.1 },
        { category_name: 'Toners',       user_count: 6,  avg_adherence: 0.68, avg_skin_score_delta:  5.3 },
        { category_name: 'Eye Creams',   user_count: 5,  avg_adherence: 0.64, avg_skin_score_delta:  4.8 },
        { category_name: 'Exfoliants',   user_count: 4,  avg_adherence: 0.59, avg_skin_score_delta:  6.9 },
    ],
    features:[
        { action_type: 'routine',         count: 142 },
        { action_type: 'products',        count: 89 },
        { action_type: 'scan',            count: 56 },
        { action_type: 'recommendations', count: 34 },
        { action_type: 'articles',        count: 21 },
        { action_type: 'progress',        count: 15 },
    ],
    // Тренды за последние 30 дней, чтобы было видно детали на графике (даже если выбрано 180 дней)
    routineTrend: _buildDailyTrend(30, 0.65, 0.10),
    scanTrend:    _buildDailyScanTrend(30, 2, 1.5), // База = 2 скана в день, отклонение ± 1.5
};

const EMPTY_KPI = { value: 0, previous_value: 0, delta_pct: 0 };

const EMPTY_STATE = {
    kpisExtended: {
        active_users:      EMPTY_KPI,
        scans:             EMPTY_KPI,
        adherence:         EMPTY_KPI,
        skin_score_delta:  EMPTY_KPI,
        new_users:         EMPTY_KPI,
        rec_acted_on_rate: 0,
        window_days: 90,
    },
    demographics:          { by_age_bucket:[], by_sex: [], window_days: 90 },
    skinConditions:        { latest:[], trend: [] },
    correlation:           { buckets:[], window_days: 90 },
    funnel:                { cohort_size: 0, steps: [] },
    retention:             { rows:[] },
    heatmap:               [],
    categoryEffectiveness: [],
    features:[],
    routineTrend:          [],
    scanTrend:[],
};

/**
 * Fetches all dashboard analytics for the selected time window.
 * Re-fetches when windowDays changes.
 * When demoMode is true, skips API calls and returns the static DEMO_DATA.
 */
export function useAnalytics(windowDays = 90, demoMode = false) {
    const [data, setData]       = useState(demoMode ? DEMO_DATA : EMPTY_STATE);
    const [loading, setLoading] = useState(!demoMode);
    const[error, setError]     = useState(null);

    useEffect(() => {
        if (demoMode) {
            setData(DEMO_DATA);
            setLoading(false);
            setError(null);
            return;
        }

        let cancelled = false;
        setLoading(true);

        (async () => {
            try {
                const[
                    kpisExtended,
                    demographics,
                    skinConditions,
                    correlation,
                    funnel,
                    retention,
                    heatmap,
                    categoryEffectiveness,
                    features,
                    routineTrend,
                    scanTrend,
                ] = await Promise.all([
                    adminService.getAnalyticsKpisExtended(windowDays),
                    adminService.getDemographics(windowDays),
                    adminService.getSkinConditions(),
                    adminService.getSkincareScanCorrelation(windowDays),
                    adminService.getOnboardingFunnel(),
                    adminService.getRetentionCohorts(),
                    adminService.getRoutineHeatmap(windowDays),
                    adminService.getCategoryEffectiveness(windowDays),
                    adminService.getFeatureUsage(),
                    adminService.getRoutineCompletionTrend(),
                    adminService.getScanTrend(),
                ]);
                if (cancelled) return;
                setData({
                    kpisExtended,
                    demographics,
                    skinConditions,
                    correlation,
                    funnel,
                    retention,
                    heatmap,
                    categoryEffectiveness,
                    features,
                    routineTrend,
                    scanTrend,
                });
            } catch (e) {
                if (!cancelled) setError(e);
            } finally {
                if (!cancelled) setLoading(false);
            }
        })();

        return () => { cancelled = true; };
    }, [windowDays, demoMode]);

    return { data, loading, error };
}