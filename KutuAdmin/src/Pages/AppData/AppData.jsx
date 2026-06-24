import React, { useState, useMemo, useCallback } from 'react';
import { useTranslation } from 'react-i18next';
import { useAppData } from '../../hooks/useAppData';

import DataTable from '../../Components/Table/DataTable';
import SearchBar from '../../Components/Widget/SearchBar/SearchBar';
import FilterBar from '../../Components/Widget/FilterBar/FilterBar';
import LocalizedDatePicker from '../../Components/Widget/LocalizedDatePicker/LocalizedDatePicker';
import { Plus, Check } from 'lucide-react';

import './AppData.css';

const emptyArticleForm = {
    article_name:     '',
    article_name_en:  '',
    article_name_kk:  '',
    article_text:     '',
    article_text_en:  '',
    article_text_kk:  '',
};

export default function AppData() {
    const { articles, policies, loading, createArticle, updatePolicy, updateArticle } = useAppData();
    const { t, i18n } = useTranslation();

    const currentLang = i18n.language?.split('-')[0] || 'ru';

    const getLoc = useCallback((item, baseKey) => {
        if (!item) return '';
        if (currentLang === 'en' && item[`${baseKey}_en`]) return item[`${baseKey}_en`];
        if (currentLang === 'kk' && item[`${baseKey}_kk`]) return item[`${baseKey}_kk`];
        return item[baseKey] || '';
    }, [currentLang]);

    const articleColumns = useMemo(() =>[
        { key: 'article_id',   label: t('appData.articles.col.id') },
        {
            key: 'article_name',
            label: t('appData.articles.col.title'),
            render: (_, row) => getLoc(row, 'article_name') || '—',
        },
        { key: 'article_date', label: t('appData.articles.col.date'), render: (val) => val ? new Date(val).toLocaleDateString('en-GB').replace(/\//g, '.') : '—' },
        {
            key: 'article_text',
            label: t('appData.articles.col.preview'),
            render: (_, row) => {
                const text = getLoc(row, 'article_text');
                return text?.length > 80 ? text.slice(0, 80) + '...' : (text || '—');
            },
        },
    ], [t, getLoc]);

    const policyColumns = useMemo(() =>[
        { key: 'legal_policies_id', label: t('appData.policies.col.id') },
        { key: 'language',          label: t('appData.policies.col.language') },
        { key: 'last_updated', label: t('appData.policies.col.updated'), render: (val) => val ? new Date(val).toLocaleDateString('en-GB').replace(/\//g, '.') : '—' },
        {
            key: 'content',
            label: t('appData.policies.col.content'),
            render: (val) => val?.length > 100 ? val.slice(0, 100) + '...' : (val || '—'),
        },
    ], [t]);

    const [articleSearch, setArticleSearch] = useState('');
    // Объединили даты в один объект для работы компонента FilterBar
    const [articleFilters, setArticleFilters] = useState({ dateFrom: '', dateTo: '' }); 
    
    const [isArticleFormOpen, setIsArticleFormOpen] = useState(false);
    const [articleEditMode, setArticleEditMode] = useState(false);
    const[editingArticleId, setEditingArticleId] = useState(null);
    const [articleForm, setArticleForm] = useState(emptyArticleForm);

    const [policySearch, setPolicySearch] = useState('');
    const[editingPolicy, setEditingPolicy] = useState(null);
    const [policyContent, setPolicyContent] = useState('');

    const handleArticleChange = (field) => (e) =>
        setArticleForm(prev => ({ ...prev, [field]: e.target.value }));

    const openArticleCreate = () => {
        setArticleForm(emptyArticleForm);
        setArticleEditMode(false);
        setEditingArticleId(null);
        setIsArticleFormOpen(true);
    };

    const openArticleEdit = (article) => {
        setArticleForm({
            article_name:     article.article_name     || '',
            article_name_en:  article.article_name_en  || '',
            article_name_kk:  article.article_name_kk  || '',
            article_text:     article.article_text      || '',
            article_text_en:  article.article_text_en  || '',
            article_text_kk:  article.article_text_kk  || '',
        });
        setArticleEditMode(true);
        setEditingArticleId(article.article_id);
        setIsArticleFormOpen(true);
    };

    const handleArticleSubmit = async (e) => {
        e.preventDefault();
        try {
            if (articleEditMode) {
                await updateArticle(editingArticleId, articleForm);
            } else {
                await createArticle(articleForm);
            }
            setIsArticleFormOpen(false);
            setArticleForm(emptyArticleForm);
            setArticleEditMode(false);
            setEditingArticleId(null);
        } catch {
            alert(t('appData.articles.error.createFailed'));
        }
    };

    const openPolicyEdit = (policy) => {
        setEditingPolicy(policy);
        setPolicyContent(policy.content || '');
    };

    const handlePolicySubmit = async (e) => {
        e.preventDefault();
        try {
            await updatePolicy(editingPolicy.legal_policies_id, { content: policyContent });
            setEditingPolicy(null);
        } catch {
            alert(t('appData.policies.error.updateFailed'));
        }
    };

    const filteredArticles = useMemo(() => {
        const s    = articleSearch.toLowerCase();
        const from = articleFilters.dateFrom ? new Date(articleFilters.dateFrom) : null;
        const to   = articleFilters.dateTo   ? new Date(articleFilters.dateTo + 'T23:59:59') : null;
        return articles.filter(a => {
            const matchesSearch =
                a.article_name?.toLowerCase().includes(s) ||
                a.article_text?.toLowerCase().includes(s);
            const date = a.article_date ? new Date(a.article_date) : null;
            const matchesFrom = !from || (date && date >= from);
            const matchesTo   = !to   || (date && date <= to);
            return matchesSearch && matchesFrom && matchesTo;
        });
    }, [articles, articleSearch, articleFilters]);

    const filteredPolicies = useMemo(() => {
        const s = policySearch.toLowerCase();
        return policies.filter(p =>
            p.language?.toLowerCase().includes(s) ||
            p.content?.toLowerCase().includes(s)
        );
    }, [policies, policySearch]);

    return (
        <div className="page">
            <h2 className="page-title">{t('appData.pageTitle')}</h2>

            {/* ── ARTICLES ─────────────────────────────────────────────── */}
            <div className="table-section">
                <div className="section-header">
                    <h3>{t('appData.articles.sectionTitle')}</h3>
                    <span className="count-badge">{t('common.total')}: {articles.length}</span>
                </div>

                {!isArticleFormOpen && (
                    <div style={{ padding: '0 20px' }}>
                        <button className="add-btn" onClick={openArticleCreate}>
                            <Plus size={16} /> {t('appData.articles.addBtn')}
                        </button>
                    </div>
                )}

                {isArticleFormOpen && (
                    <div className="add-form-container">
                        {/* Форма создания/редактирования (без изменений) */}
                        <h4>{articleEditMode ? t('appData.articles.editFormTitle') : t('appData.articles.newFormTitle')}</h4>
                        <form onSubmit={handleArticleSubmit} className="add-city-form">
                            <div className="brands-form-grid">
                                <div className="brands-form-section">
                                    <p className="brands-form-section-label">{t('appData.articles.form.sectionRu')}</p>
                                    <div className="form-inputs">
                                        <input type="text" placeholder={t('appData.articles.form.titlePlaceholder')} value={articleForm.article_name} onChange={handleArticleChange('article_name')} required />
                                        <textarea rows={4} placeholder={t('appData.articles.form.textPlaceholder')} value={articleForm.article_text} onChange={handleArticleChange('article_text')} required style={{ resize: 'vertical' }} />
                                    </div>
                                </div>
                                <div className="brands-form-section">
                                    <p className="brands-form-section-label">{t('appData.articles.form.sectionEn')}</p>
                                    <div className="form-inputs">
                                        <input type="text" placeholder={t('appData.articles.form.titleEnPlaceholder')} value={articleForm.article_name_en} onChange={handleArticleChange('article_name_en')} />
                                        <textarea rows={4} placeholder={t('appData.articles.form.textEnPlaceholder')} value={articleForm.article_text_en} onChange={handleArticleChange('article_text_en')} style={{ resize: 'vertical' }} />
                                    </div>
                                </div>
                                <div className="brands-form-section">
                                    <p className="brands-form-section-label">{t('appData.articles.form.sectionKk')}</p>
                                    <div className="form-inputs">
                                        <input type="text" placeholder={t('appData.articles.form.titleKkPlaceholder')} value={articleForm.article_name_kk} onChange={handleArticleChange('article_name_kk')} />
                                        <textarea rows={4} placeholder={t('appData.articles.form.textKkPlaceholder')} value={articleForm.article_text_kk} onChange={handleArticleChange('article_text_kk')} style={{ resize: 'vertical' }} />
                                    </div>
                                </div>
                            </div>
                            <div className="form-actions">
                                <button type="submit" className="save-btn">
                                    <Check size={16} /> {articleEditMode ? t('common.save') : t('common.create')}
                                </button>
                                <button type="button" className="cancel-btn" onClick={() => { setIsArticleFormOpen(false); setArticleEditMode(false); }}>{t('common.cancel')}</button>
                            </div>
                        </form>
                    </div>
                )}

                <div className="table-controls">
                    <SearchBar value={articleSearch} onChange={setArticleSearch} placeholder={t('appData.articles.searchPlaceholder')} />
                    
                    {/* Добавили FilterBar с датами внутри */}
                    <FilterBar 
                        filters={[]} 
                        activeFilters={articleFilters}
                        onReset={() => { setArticleFilters({ dateFrom: '', dateTo: '' }); setArticleSearch(''); }}
                    >
                        <div className="date-filter">
                            <LocalizedDatePicker
                                value={articleFilters.dateFrom}
                                onChange={val => setArticleFilters(f => ({ ...f, dateFrom: val }))}
                                placeholder={t('appData.articles.filter.dateFrom')}
                                className="filter-date-input"
                            />
                            <span className="date-filter-sep">—</span>
                            <LocalizedDatePicker
                                value={articleFilters.dateTo}
                                onChange={val => setArticleFilters(f => ({ ...f, dateTo: val }))}
                                placeholder={t('appData.articles.filter.dateTo')}
                                className="filter-date-input"
                            />
                        </div>
                    </FilterBar>
                </div>

                {loading ? (
                    <div style={{ padding: '40px', textAlign: 'center', color: 'var(--text-muted)' }}>{t('common.loading')}</div>
                ) : (
                    <DataTable
                        idKey="article_id"
                        columns={articleColumns}
                        data={filteredArticles}
                        onEdit={openArticleEdit}
                    />
                )}
            </div>

            <div className="table-section" style={{ marginTop: 32 }}>
                <div className="section-header">
                    <h3>{t('appData.policies.sectionTitle')}</h3>
                    <span className="count-badge">{t('common.total')}: {policies.length}</span>
                </div>

                {editingPolicy && (
                    <div className="add-form-container">
                        <h4>{t('appData.policies.editTitle', { lang: editingPolicy.language?.toUpperCase() })}</h4>
                        <form onSubmit={handlePolicySubmit} className="add-city-form">
                            <div className="form-inputs">
                                <textarea
                                    rows={10}
                                    placeholder={t('appData.policies.form.textPlaceholder')}
                                    value={policyContent}
                                    onChange={(e) => setPolicyContent(e.target.value)}
                                    required
                                    style={{ resize: 'vertical', width: '100%' }}
                                />
                            </div>
                            <div className="form-actions">
                                <button type="submit" className="save-btn"><Check size={16} /> {t('common.save')}</button>
                                <button type="button" className="cancel-btn" onClick={() => setEditingPolicy(null)}>{t('common.cancel')}</button>
                            </div>
                        </form>
                    </div>
                )}

                <div className="table-controls">
                    <SearchBar value={policySearch} onChange={setPolicySearch} placeholder={t('appData.policies.searchPlaceholder')} />
                </div>

                {loading ? (
                    <div style={{ padding: '40px', textAlign: 'center', color: 'var(--text-muted)' }}>{t('common.loading')}</div>
                ) : (
                    <DataTable
                        idKey="legal_policies_id"
                        columns={policyColumns}
                        data={filteredPolicies}
                        onEdit={openPolicyEdit}
                    />
                )}
            </div>
        </div>
    );
}