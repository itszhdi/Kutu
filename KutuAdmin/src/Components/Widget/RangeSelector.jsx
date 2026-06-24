import React from 'react';
import { useTranslation } from 'react-i18next';
import './RangeSelector.css';

const OPTIONS = [
    { key: '30',  days: 30,  labelKey: 'range.30d' },
    { key: '90',  days: 90,  labelKey: 'range.90d' },
    { key: '180', days: 180, labelKey: 'range.6mo' },
];

export default function RangeSelector({ value, onChange }) {
    const { t } = useTranslation();
    return (
        <div className="range-selector" role="tablist">
            {OPTIONS.map(opt => (
                <button
                    key={opt.key}
                    type="button"
                    role="tab"
                    aria-selected={value === opt.days}
                    className={value === opt.days ? 'active' : ''}
                    onClick={() => onChange(opt.days)}
                >
                    {t(opt.labelKey)}
                </button>
            ))}
        </div>
    );
}
