import React from 'react';
import { useTranslation } from 'react-i18next';
import { ResponsiveContainer } from 'recharts';
import { useChartColors } from '../../hooks/useChartColors';
import './ChartCard.css';

/**
 * Reusable chart wrapper — absorbs loading / empty / theming boilerplate.
 *
 * Usage:
 *   <ChartCard title="..." height={280} isEmpty={data.length === 0}>
 *       {({ colors }) => (
 *           <LineChart data={data}>...</LineChart>
 *       )}
 *   </ChartCard>
 *
 * The render-prop receives { colors } so child charts can pull themed
 * grid / axis / tooltip styles without each chart re-calling useChartColors.
 */
export default function ChartCard({
    title,
    subtitle,
    height = 280,
    isEmpty = false,
    loading = false,
    headerRight,
    className = '',
    children,
}) {
    const { t } = useTranslation();
    const colors = useChartColors();

    return (
        <div className={`chart-card ${className}`}>
            <div className="chart-card__header">
                <div>
                    {title && <h3 className="chart-card__title">{title}</h3>}
                    {subtitle && <p className="chart-card__subtitle">{subtitle}</p>}
                </div>
                {headerRight && <div className="chart-card__header-right">{headerRight}</div>}
            </div>

            {loading ? (
                <div className="chart-card__state" style={{ height }}>
                    {t('common.loading')}
                </div>
            ) : isEmpty ? (
                <div className="chart-card__state" style={{ height }}>
                    {t('common.noData')}
                </div>
            ) : (
                <ResponsiveContainer width="100%" height={height}>
                    {typeof children === 'function' ? children({ colors }) : children}
                </ResponsiveContainer>
            )}
        </div>
    );
}
