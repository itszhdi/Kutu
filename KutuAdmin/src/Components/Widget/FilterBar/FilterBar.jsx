import React from 'react';
import { useTranslation } from 'react-i18next';
import './FilterBar.css';
import { CgClose } from "react-icons/cg";
import { Filter } from 'lucide-react';

export default function FilterBar({ filters =[], activeFilters, onChange, onReset, children }) {
    const { t } = useTranslation();

    return (
        <div className="filter-bar">
            <div className="filter-group-icon">
                <Filter size={18} />
                <span>{t('common.filters')}</span>
            </div>

            <div className="filters-list">
                {filters.map((filter) => (
                    <div key={filter.key} className="filter-item">
                        <select
                            value={activeFilters[filter.key] || ''}
                            onChange={(e) => onChange(filter.key, e.target.value)}
                            className="filter-select"
                        >
                            <option value="">{filter.label} ({t('common.all')})</option>
                            {filter.options.map((opt) => (
                                <option key={opt.value} value={opt.value}>
                                    {opt.text}
                                </option>
                            ))}
                        </select>
                    </div>
                ))}
                
                {children}
            </div>

            {Object.values(activeFilters).some(v => v !== '') && (
                <button className="reset-filters-btn" onClick={onReset} title={t('common.filters')}>
                    <CgClose />
                </button>
            )}
        </div>
    );
}