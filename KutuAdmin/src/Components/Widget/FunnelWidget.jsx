import React from 'react';
import { useTranslation } from 'react-i18next';
import { SERIES_COLORS } from './ChartPalette';
import './FunnelWidget.css';

export default function FunnelWidget({ steps = [], cohortSize = 0 }) {
    const { t } = useTranslation();
    if (cohortSize === 0 || steps.length === 0) {
        return <div className="funnel__empty">{t('common.noData')}</div>;
    }

    return (
        <div className="funnel">
            {steps.map((s, idx) => {
                const widthPct = Math.max(s.pct_of_signups * 100, 3);
                const color = SERIES_COLORS[idx % SERIES_COLORS.length];
                const prevCount = idx > 0 ? steps[idx - 1].user_count : s.user_count;
                const dropPct = prevCount > 0 ? ((prevCount - s.user_count) / prevCount) * 100 : 0;
                return (
                    <div className="funnel__row" key={s.step}>
                        <div className="funnel__label">
                            <span className="funnel__step-name">{t(`funnel.step.${s.step}`, s.step)}</span>
                            {idx > 0 && dropPct > 0 && (
                                <span className="funnel__drop">-{dropPct.toFixed(0)}%</span>
                            )}
                        </div>
                        <div className="funnel__bar-wrap">
                            <div
                                className="funnel__bar"
                                style={{ width: `${widthPct}%`, background: color }}
                            />
                            <span className="funnel__bar-value">
                                {s.user_count} · {(s.pct_of_signups * 100).toFixed(0)}%
                            </span>
                        </div>
                    </div>
                );
            })}
        </div>
    );
}
