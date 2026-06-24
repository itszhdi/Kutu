import React, { useMemo, useState } from 'react';
import { useTranslation } from 'react-i18next';
import {
    BarChart, Bar, LineChart, Line, ComposedChart,
    AreaChart, Area,
    RadarChart, PolarGrid, PolarAngleAxis, PolarRadiusAxis, Radar,
    XAxis, YAxis, CartesianGrid, Tooltip, Legend, Cell,
} from 'recharts';
import {
    Users, Activity, CheckCircle, TrendingUp, UserPlus,
    ArrowUp, ArrowDown, Minus,
} from 'lucide-react';

import { useAnalytics } from '../../hooks/useAnalytics';
import ChartCard from '../../Components/Widget/ChartCard';
import RangeSelector from '../../Components/Widget/RangeSelector';
import HeatmapWidget from '../../Components/Widget/HeatmapWidget';
import {
    PALETTES, SERIES_COLORS, SEMANTIC_COLORS, colorForSegment, heatmapColor,
} from '../../Components/Widget/ChartPalette';
import './Dashboard.css';

export default function Dashboard() {
    const { t } = useTranslation();
    const[windowDays, setWindowDays] = useState(90);
    
    const isDemoMode = windowDays === 180;

    const { data, loading } = useAnalytics(windowDays, isDemoMode);

    const {
        kpisExtended, demographics, skinConditions, correlation,
        funnel, retention, heatmap, categoryEffectiveness,
        features, routineTrend, scanTrend,
    } = data;

    // ── Derived data ───────────────────────────────────────────────
    const correlationChartData = useMemo(
        () => correlation.buckets.map(b => ({
            name: t(`dashboard.bucket.${b.bucket}`, b.bucket),
            skinDelta: Number(b.avg_skin_score_delta.toFixed(2)),
            adherencePct: Number((b.avg_adherence * 100).toFixed(1)),
            users: b.user_count,
        })),
        [correlation.buckets, t],
    );

    // Merge scan-trend + routine-trend on date
    const scanAdherenceData = useMemo(() => {
        const adherenceByDate = new Map(routineTrend.map(r =>[r.date, r.overall]));
        return scanTrend.map(s => ({
            date: s.date,
            scans: s.count,
            adherence: (adherenceByDate.get(s.date) ?? 0) * 100,
        }));
    }, [scanTrend, routineTrend]);

    const skinRadarData = useMemo(
        () => skinConditions.latest.map(p => ({
            condition: t(`skinCondition.${p.condition}`, p.condition),
            score: Number(p.avg_score.toFixed(1)),
        })),
        [skinConditions.latest, t],
    );

    // Flatten trend rows into chart-ready data with condition-keyed columns
    const skinTrendData = useMemo(() => {
        const allConditions = new Set();
        skinConditions.trend.forEach(r => {
            Object.keys(r.conditions).forEach(c => allConditions.add(c));
        });
        return {
            conditions: Array.from(allConditions),
            rows: skinConditions.trend.map(r => ({ month: r.month, ...r.conditions })),
        };
    },[skinConditions.trend]);

    const featureChartData = useMemo(
        () => features.slice(0, 10).map(f => ({ name: f.action_type, value: f.count })),
        [features],
    );

    const demographicsAgeData = useMemo(
        () => demographics.by_age_bucket.map(s => ({
            name: s.segment,
            users: s.user_count,
            adherence: Number((s.avg_adherence * 100).toFixed(1)),
        })),
        [demographics.by_age_bucket],
    );

    const demographicsSexData = useMemo(
        () => demographics.by_sex.map(s => ({
            name: t(`segment.${s.segment}`, s.segment),
            users: s.user_count,
            adherence: Number((s.avg_adherence * 100).toFixed(1)),
        })),
        [demographics.by_sex, t],
    );

    if (loading) {
        return (
            <div className="dashboard-container">
                <div className="dashboard-loading">{t('common.loading')}</div>
            </div>
        );
    }

    return (
        <div className="dashboard-container">
            <div className="dashboard-header">
                <h1 className="dashboard-title">{t('dashboard.title')}</h1>
                <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
                    <RangeSelector value={windowDays} onChange={setWindowDays} />
                </div>
            </div>

            {/* ═══ Section 1 — KPI tiles ═══ */}
            <div className="summary-cards">
                <KpiTile
                    icon={<Users size={20} />}
                    label={t('dashboard.kpi.mau')}
                    kpi={kpisExtended.active_users}
                    color="#4D85C0"
                />
                <KpiTile
                    icon={<Activity size={20} />}
                    label={t('dashboard.kpi.scansWindow')}
                    kpi={kpisExtended.scans}
                    color="#B689D8"
                />
                <KpiTile
                    icon={<CheckCircle size={20} />}
                    label={t('dashboard.kpi.adherenceWindow')}
                    kpi={kpisExtended.adherence}
                    color="#7A80BE"
                    format="percent"
                />
                <KpiTile
                    icon={<TrendingUp size={20} />}
                    label={t('dashboard.kpi.skinScoreDelta')}
                    kpi={kpisExtended.skin_score_delta}
                    color="#FFB74D"
                    format="delta"
                />
                <KpiTile
                    icon={<UserPlus size={20} />}
                    label={t('dashboard.kpi.newUsers')}
                    kpi={kpisExtended.new_users}
                    color="#F18F8E"
                />
            </div>

            <h2 className="section-title">{t('dashboard.section.core')}</h2>
            <div className="charts-grid">
                <ChartCard
                    title={t('dashboard.chart.correlationTitle')}
                    subtitle={t('dashboard.chart.correlationSub')}
                    height={320}
                    isEmpty={correlationChartData.length === 0}
                >
                    {({ colors }) => (
                        <BarChart data={correlationChartData} margin={{ top: 10, right: 16, left: 0, bottom: 8 }}>
                            <CartesianGrid strokeDasharray="3 3" vertical={false} stroke={colors.gridColor} />
                            <XAxis
                                dataKey="name"
                                tick={{ fontSize: 11, fill: colors.axisTickColor }}
                                tickLine={false}
                                axisLine={{ stroke: colors.axisLineColor }}
                            />
                            <YAxis
                                yAxisId="left"
                                tick={{ fontSize: 11, fill: colors.axisTickColor }}
                                tickLine={false}
                                axisLine={false}
                                label={{ value: 'Δ', position: 'insideLeft', fontSize: 11, fill: colors.axisTickColor }}
                            />
                            <YAxis
                                yAxisId="right"
                                orientation="right"
                                domain={[0, 100]}
                                tickFormatter={v => `${v}%`}
                                tick={{ fontSize: 11, fill: colors.axisTickColor }}
                                tickLine={false}
                                axisLine={false}
                            />
                            <Tooltip
                                contentStyle={colors.tooltipStyle}
                                formatter={(val, name) => {
                                    if (name === t('dashboard.series.adherence')) return [`${val}%`, name];
                                    return [val, name];
                                }}
                            />
                            <Legend wrapperStyle={{ fontSize: 12, color: colors.legendColor }} />
                            <Bar yAxisId="left"  dataKey="skinDelta"    name={t('dashboard.series.skinScoreDelta')} fill={PALETTES.blue[0]} radius={[4, 4, 0, 0]} />
                            <Bar yAxisId="right" dataKey="adherencePct" name={t('dashboard.series.adherence')}       fill={PALETTES.blue[2]} radius={[4, 4, 0, 0]} />
                        </BarChart>
                    )}
                </ChartCard>

                <ChartCard
                    title={t('dashboard.chart.scanAdherenceTitle')}
                    subtitle={t('dashboard.chart.scanAdherenceSub')}
                    height={320}
                    isEmpty={scanAdherenceData.every(d => d.scans === 0 && d.adherence === 0)}
                >
                    {({ colors }) => (
                        <ComposedChart data={scanAdherenceData} margin={{ top: 10, right: 16, left: 0, bottom: 0 }}>
                            <CartesianGrid strokeDasharray="3 3" vertical={false} stroke={colors.gridColor} />
                            <XAxis
                                dataKey="date"
                                tick={{ fontSize: 10, fill: colors.axisTickColor }}
                                tickLine={false}
                                axisLine={{ stroke: colors.axisLineColor }}
                                tickFormatter={s => new Date(s).toLocaleDateString(undefined, { month: 'short', day: 'numeric' })}
                                interval={Math.max(0, Math.floor(scanAdherenceData.length / 8) - 1)}
                            />
                            <YAxis yAxisId="left"  tick={{ fontSize: 11, fill: colors.axisTickColor }} tickLine={false} axisLine={false} />
                            <YAxis
                                yAxisId="right" orientation="right" domain={[0, 100]}
                                tickFormatter={v => `${v}%`}
                                tick={{ fontSize: 11, fill: colors.axisTickColor }} tickLine={false} axisLine={false}
                            />
                            <Tooltip contentStyle={colors.tooltipStyle} />
                            <Legend wrapperStyle={{ fontSize: 12, color: colors.legendColor }} />
                            <Bar  yAxisId="left"  dataKey="scans"     name={t('dashboard.series.scans')}     fill={PALETTES.purple[0]} radius={[3, 3, 0, 0]} />
                            <Line yAxisId="right" dataKey="adherence" name={t('dashboard.series.adherence')} stroke={PALETTES.amber[0]}  strokeWidth={2.5} dot={false} />
                        </ComposedChart>
                    )}
                </ChartCard>
            </div>

            {/* ═══ Section 3 — Skin health breakdown ═══ */}
            <h2 className="section-title">{t('dashboard.section.skin')}</h2>
            <div className="charts-grid">
                <ChartCard
                    title={t('dashboard.chart.skinRadarTitle')}
                    height={320}
                    isEmpty={skinRadarData.length === 0}
                >
                    {({ colors }) => (
                        <RadarChart data={skinRadarData} outerRadius={110}>
                            <PolarGrid stroke={colors.polarGridColor} />
                            <PolarAngleAxis dataKey="condition" tick={{ fontSize: 11, fill: colors.polarAxisColor }} />
                            <PolarRadiusAxis domain={[0, 100]} tick={{ fontSize: 10, fill: colors.axisTickColor }} axisLine={false} />
                            <Radar
                                name={t('dashboard.chart.avgScore')}
                                dataKey="score"
                                stroke={PALETTES.red[0]}
                                fill={PALETTES.red[0]}
                                fillOpacity={0.38}
                            />
                            <Tooltip contentStyle={colors.tooltipStyle} />
                        </RadarChart>
                    )}
                </ChartCard>

                <ChartCard
                    title={t('dashboard.chart.skinTrendTitle')}
                    height={320}
                    isEmpty={skinTrendData.rows.length === 0}
                >
                    {({ colors }) => (
                        <AreaChart data={skinTrendData.rows} margin={{ top: 10, right: 16, left: 0, bottom: 0 }}>
                            <CartesianGrid strokeDasharray="3 3" vertical={false} stroke={colors.gridColor} />
                            <XAxis dataKey="month" tick={{ fontSize: 11, fill: colors.axisTickColor }} tickLine={false} axisLine={{ stroke: colors.axisLineColor }} />
                            <YAxis domain={[0, 100]} tick={{ fontSize: 11, fill: colors.axisTickColor }} tickLine={false} axisLine={false} />
                            <Tooltip contentStyle={colors.tooltipStyle} />
                            <Legend wrapperStyle={{ fontSize: 11, color: colors.legendColor }} />
                            {skinTrendData.conditions.map((cond, idx) => (
                                <Area
                                    key={cond}
                                    type="monotone"
                                    dataKey={cond}
                                    name={t(`skinCondition.${cond}`, cond)}
                                    stackId="1"
                                    stroke={PALETTES.red[idx % PALETTES.red.length]}
                                    fill={PALETTES.red[idx % PALETTES.red.length]}
                                    fillOpacity={0.6}
                                />
                            ))}
                        </AreaChart>
                    )}
                </ChartCard>
            </div>

            {/* ═══ Section 4 — Engagement: what's used vs idle ═══ */}
            <h2 className="section-title">{t('dashboard.section.engagement')}</h2>
            <div className="charts-grid">
                <ChartCard
                    title={t('dashboard.chart.featureUsageTitle')}
                    height={300}
                    isEmpty={featureChartData.length === 0}
                >
                    {({ colors }) => (
                        <BarChart data={featureChartData} layout="vertical" margin={{ top: 5, right: 16, left: 10, bottom: 5 }}>
                            <CartesianGrid strokeDasharray="3 3" horizontal={false} stroke={colors.gridColor} />
                            <XAxis type="number" tick={{ fontSize: 11, fill: colors.axisTickColor }} tickLine={false} axisLine={false} />
                            <YAxis type="category" dataKey="name" tick={{ fontSize: 11, fill: colors.axisTickColor }} tickLine={false} axisLine={false} width={100} />
                            <Tooltip contentStyle={colors.tooltipStyle} cursor={{ fill: colors.cursorFill }} />
                            <Bar dataKey="value" radius={[0, 4, 4, 0]}>
                                {featureChartData.map((_, i) => (
                                    <Cell key={i} fill={PALETTES.amber[i % PALETTES.amber.length]} />
                                ))}
                            </Bar>
                        </BarChart>
                    )}
                </ChartCard>

             <ChartCard
                    title={t('dashboard.chart.heatmapTitle')}
                    height={300}
                    isEmpty={heatmap.length === 0}
                >
                    {({ colors }) => (
                        <HeatmapWidget data={heatmap} colors={colors} />
                    )}
                </ChartCard>
            </div>

            {/* ═══ Section 5 — Users & cohorts ═══ */}
            <h2 className="section-title">{t('dashboard.section.users')}</h2>
            <div className="charts-grid">
                <ChartCard
                    title={t('dashboard.chart.demographicsAgeTitle')}
                    height={280}
                    isEmpty={demographicsAgeData.length === 0}
                >
                    {({ colors }) => (
                        <BarChart data={demographicsAgeData} margin={{ top: 10, right: 10, left: 0, bottom: 0 }}>
                            <CartesianGrid strokeDasharray="3 3" vertical={false} stroke={colors.gridColor} />
                            <XAxis dataKey="name" tick={{ fontSize: 11, fill: colors.axisTickColor }} tickLine={false} axisLine={{ stroke: colors.axisLineColor }} />
                            <YAxis yAxisId="l" tick={{ fontSize: 10, fill: colors.axisTickColor }} tickLine={false} axisLine={false} />
                            <YAxis yAxisId="r" orientation="right" domain={[0, 100]} tickFormatter={v => `${v}%`} tick={{ fontSize: 10, fill: colors.axisTickColor }} tickLine={false} axisLine={false} />
                            <Tooltip contentStyle={colors.tooltipStyle} />
                            <Legend wrapperStyle={{ fontSize: 11, color: colors.legendColor }} />
                            <Bar yAxisId="l" dataKey="users"     name={t('dashboard.series.users')}     fill={PALETTES.blue[0]} radius={[3, 3, 0, 0]} />
                            <Bar yAxisId="r" dataKey="adherence" name={t('dashboard.series.adherence')} fill={PALETTES.blue[2]} radius={[3, 3, 0, 0]} />
                        </BarChart>
                    )}
                </ChartCard>

                <ChartCard
                    title={t('dashboard.chart.demographicsSexTitle')}
                    height={280}
                    isEmpty={demographicsSexData.length === 0}
                >
                    {({ colors }) => (
                        <BarChart data={demographicsSexData} margin={{ top: 10, right: 10, left: 0, bottom: 0 }}>
                            <CartesianGrid strokeDasharray="3 3" vertical={false} stroke={colors.gridColor} />
                            <XAxis dataKey="name" tick={{ fontSize: 11, fill: colors.axisTickColor }} tickLine={false} axisLine={{ stroke: colors.axisLineColor }} />
                            <YAxis yAxisId="l" tick={{ fontSize: 10, fill: colors.axisTickColor }} tickLine={false} axisLine={false} />
                            <YAxis yAxisId="r" orientation="right" domain={[0, 100]} tickFormatter={v => `${v}%`} tick={{ fontSize: 10, fill: colors.axisTickColor }} tickLine={false} axisLine={false} />
                            <Tooltip contentStyle={colors.tooltipStyle} />
                            <Legend wrapperStyle={{ fontSize: 11, color: colors.legendColor }} />
                            <Bar yAxisId="l" dataKey="users"     name={t('dashboard.series.users')}     fill={PALETTES.purple[0]} radius={[3, 3, 0, 0]}>
                                {demographicsSexData.map((d, i) => <Cell key={i} fill={PALETTES.purple[i % PALETTES.purple.length]} />)}
                            </Bar>
                            <Bar yAxisId="r" dataKey="adherence" name={t('dashboard.series.adherence')} fill={PALETTES.purple[3]} radius={[3, 3, 0, 0]} />
                        </BarChart>
                    )}
                </ChartCard>
            </div>
        </div>
    );
}

// ════════════════════════════════════════════════════════════════════
// Sub-components
// ════════════════════════════════════════════════════════════════════

function KpiTile({ icon, label, kpi, color, format = 'number' }) {
    const { t } = useTranslation();
    const value = kpi?.value ?? 0;
    const deltaPct = kpi?.delta_pct ?? 0;

    const display =
        format === 'percent' ? `${(value * 100).toFixed(1)}%`
        : format === 'delta' ? (value >= 0 ? `+${value.toFixed(2)}` : value.toFixed(2))
        : Number.isInteger(value) ? value : value.toFixed(1);

    return (
        <div className="stat-card">
            <div className="stat-icon" style={{ background: color }}>
                {icon}
            </div>
            <div className="stat-info">
                <span>{label}</span>
                <strong>{display}</strong>
                </div>
            </div>
    );
}