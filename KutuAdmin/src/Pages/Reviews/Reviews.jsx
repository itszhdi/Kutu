import React, { useState, useMemo } from 'react';
import { useTranslation } from 'react-i18next';
import { useReviews } from '../../hooks/useReviews';

import DataTable from '../../Components/Table/DataTable';
import SearchBar from '../../Components/Widget/SearchBar/SearchBar';
import FilterBar from '../../Components/Widget/FilterBar/FilterBar';
import LocalizedDatePicker from '../../Components/Widget/LocalizedDatePicker/LocalizedDatePicker';

import './Reviews.css';

const StarRating = ({ value }) => (
    <span style={{ color: '#FFB74D', letterSpacing: 2, fontSize: 15 }}>
        {'★'.repeat(value)}{'☆'.repeat(5 - value)}
    </span>
);

export default function Reviews() {
    const { reviews, cosmetics, loading, deleteReview } = useReviews();
    const { t, i18n } = useTranslation();
    const lang = i18n.language?.split('-')[0] || 'ru';
    const [searchTerm, setSearchTerm] = useState('');
    const [activeFilters, setActiveFilters] = useState({ mark: '', dateFrom: '', dateTo: '' });

    const cosmeticMap = useMemo(() => {
        const lang = i18n.language?.split('-')[0] || 'ru';
        return Object.fromEntries(cosmetics.map(c => {
            const name =
                (lang === 'en' && c.product_name_en) ? c.product_name_en :
                (lang === 'kk' && c.product_name_kk) ? c.product_name_kk :
                c.product_name || c.product_name_en || c.product_name_kk || '';
            return [c.cosmetic_id, name];
        }));
    }, [cosmetics, i18n.language]);

    const columns = useMemo(() => [
        { key: 'review_id',   label: t('reviews.col.id') },
        { key: 'username',    label: t('reviews.col.user') },
        {
            key: 'cosmetic_id',
            label: t('reviews.col.product'),
            render: (val) => cosmeticMap[val] || `#${val}`,
        },
        {
            key: 'mark',
            label: t('reviews.col.mark'),
            render: (val) => <StarRating value={val} />,
        },
        {
            key: 'review',
            label: t('reviews.col.review'),
            render: (val) => val?.length > 60 ? val.slice(0, 60) + '...' : (val || '—'),
        },
        { key: 'review_date', label: t('reviews.col.date'), render: (val) => val ? new Date(val).toLocaleDateString('en-GB').replace(/\//g, '.') : '—' },
    ], [t, cosmeticMap]);

    const filterConfig = useMemo(() => [
        {
            key: 'mark',
            label: t('reviews.filter.mark'),
            options: [1, 2, 3, 4, 5].map(n => ({ value: String(n), text: `${n} ★` })),
        },
    ], [t]);

    const stats = useMemo(() => {
        if (!reviews.length) return { total: 0, recentCount: 0, fiveStars: 0 };
        const total     = reviews.length;
        const cutoff    = new Date();
        cutoff.setDate(cutoff.getDate() - 30);
        const recentCount = reviews.filter(r => r.review_date && new Date(r.review_date) >= cutoff).length;
        const fiveStars = reviews.filter(r => r.mark === 5).length;
        return { total, recentCount, fiveStars };
    }, [reviews]);

    const filteredReviews = useMemo(() => {
        const s = searchTerm.toLowerCase();
        const from = activeFilters.dateFrom ? new Date(activeFilters.dateFrom) : null;
        const to   = activeFilters.dateTo   ? new Date(activeFilters.dateTo + 'T23:59:59') : null;
        return reviews.filter(r => {
            const matchesSearch =
                r.username?.toLowerCase().includes(s) ||
                r.review?.toLowerCase().includes(s);
            const matchesMark = !activeFilters.mark || String(r.mark) === activeFilters.mark;
            const date = r.review_date ? new Date(r.review_date) : null;
            const matchesFrom = !from || (date && date >= from);
            const matchesTo   = !to   || (date && date <= to);
            return matchesSearch && matchesMark && matchesFrom && matchesTo;
        });
    }, [reviews, searchTerm, activeFilters]);

    const handleReset = () => {
        setActiveFilters({ mark: '', dateFrom: '', dateTo: '' });
        setSearchTerm('');
    };

    return (
        <div className="page">
            <h2 className="page-title">{t('reviews.pageTitle')}</h2>

            <div className="summary-cards">
                <div className="stat-card">
                    <div className="stat-info">
                        <span>{t('reviews.stats.total')}</span>
                        <strong>{stats.total}</strong>
                    </div>
                </div>
                <div className="stat-card">
                    <div className="stat-info">
                        <span>{t('reviews.stats.recentCount')}</span>
                        <strong>{stats.recentCount}</strong>
                    </div>
                </div>
                <div className="stat-card">
                    <div className="stat-info">
                        <span>{t('reviews.stats.fiveStars')}</span>
                        <strong>{stats.fiveStars}</strong>
                    </div>
                </div>
            </div>

            <div className="table-section">
                <div className="table-controls">
                    <SearchBar
                        value={searchTerm}
                        onChange={setSearchTerm}
                        placeholder={t('reviews.searchPlaceholder')}
                    />
                    <FilterBar
                        filters={filterConfig}
                        activeFilters={activeFilters}
                        onChange={(k, v) => setActiveFilters({ ...activeFilters, [k]: v })}
                        onReset={handleReset}
                    >
                        <div className="date-filter">
                            <LocalizedDatePicker
                                value={activeFilters.dateFrom}
                                onChange={val => setActiveFilters(f => ({ ...f, dateFrom: val }))}
                                placeholder={t('reviews.filter.dateFrom')}
                                className="filter-date-input"
                            />
                            <span className="date-filter-sep">—</span>
                            <LocalizedDatePicker
                                value={activeFilters.dateTo}
                                onChange={val => setActiveFilters(f => ({ ...f, dateTo: val }))}
                                placeholder={t('reviews.filter.dateTo')}
                                className="filter-date-input"
                            />
                        </div>
                    </FilterBar>
                </div>

                {loading ? (
                    <div style={{ padding: '40px', textAlign: 'center', color: 'var(--text-muted)' }}>{t('common.loading')}</div>
                ) : (
                    <DataTable
                        idKey="review_id"
                        columns={columns}
                        data={filteredReviews}
                        onDelete={deleteReview}
                    />
                )}
            </div>
        </div>
    );
}
