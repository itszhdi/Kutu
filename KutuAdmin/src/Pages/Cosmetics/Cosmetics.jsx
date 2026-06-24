import React, { useState, useEffect, useMemo, useCallback, useRef } from 'react';
import { adminService } from '../../api/adminService';
import { useLocation } from 'react-router-dom';
import { useTranslation } from 'react-i18next';
import { useCosmetics } from '../../hooks/useCosmetics';
import { useShopImport } from '../../hooks/useShopImport';
import { STATIC_URL } from '../../api/axiosConfig';
import { Plus, Check, Eye } from 'lucide-react';

import DataTable from '../../Components/Table/DataTable';
import SearchBar from '../../Components/Widget/SearchBar/SearchBar';
import FilterBar from '../../Components/Widget/FilterBar/FilterBar';
import ProgressBar from '../../Components/ProgressBar/ProgressBar';
import ImportProgressModal from '../../Components/ImportProgressModal/ImportProgressModal';

import './Cosmetics.css';

const emptyForm = {
    _id: null,
    product_name: '',
    product_name_en: '',
    product_name_kk: '',
    composition: '',
    composition_en: '',
    composition_kk: '',
    description: '',
    description_en: '',
    description_kk: '',
    usage: '',
    usage_en: '',
    usage_kk: '',
    purpose: '',
    purpose_en: '',
    purpose_kk: '',
    price: '',
    volume: '',
    age: '',
    photo: '',
    brand_id: '',
    category_id: '',
    type_id: '',
};

export default function Cosmetics() {
    const { cosmetics, brandMap, typeMap, categoryMap, brands, types, categories, loading, deleteCosmetic, createCosmetic, updateCosmetic, reloadCosmetics } = useCosmetics();
    const { shops, jobs, startImport, clearJob } = useShopImport();

    const { t, i18n } = useTranslation();
    const location = useLocation();

    const[searchTerm, setSearchTerm] = useState('');
    const[activeFilters, setActiveFilters] = useState({ brandName: '', categoryName: '', typeName: '' });
    const [priceLimit, setPriceLimit] = useState(0);

    const[sortKey, setSortKey] = useState('cosmetic_id');
    const[sortDir, setSortDir] = useState('desc');

    const[isFormOpen, setIsFormOpen] = useState(false);
    const [editMode, setEditMode] = useState(false);
    const[formData, setFormData] = useState(emptyForm);
    const [photoFile, setPhotoFile] = useState(null);

    const [toast, setToast] = useState(null);
    const[activeModal, setActiveModal] = useState(null);

    const[isPriceOpen, setIsPriceOpen] = useState(false);
    const priceRef = useRef(null);

    const prevJobStatusRef = useRef({});

    const currentLang = i18n.language?.split('-')[0] || 'ru';

    const getLoc = useCallback((item, baseKey) => {
        if (!item) return '';
        if (currentLang === 'en' && item[`${baseKey}_en`]) return item[`${baseKey}_en`];
        if (currentLang === 'kk' && item[`${baseKey}_kk`]) return item[`${baseKey}_kk`];
        return item[baseKey] || '';
    },[currentLang]);

    const SORT_OPTIONS = useMemo(() => [
        { value: 'cosmetic_id_desc', label: 'ID ↓' },
        { value: 'cosmetic_id_asc',  label: 'ID ↑' },
        { value: 'product_name_asc', label: t('cosmetics.sort.nameAsc') },
        { value: 'product_name_desc',label: t('cosmetics.sort.nameDesc') },
    ], [t]);

    const showToast = useCallback((msg, type = 'success') => {
        setToast({ msg, type });
        setTimeout(() => setToast(null), 3000);
    },[]);

    const absoluteMaxPrice = useMemo(() => {
        if (!cosmetics || cosmetics.length === 0) return 0;
        return Math.max(...cosmetics.map(c => c.price || 0));
    }, [cosmetics]);

    useEffect(() => {
        if (absoluteMaxPrice > 0) setPriceLimit(absoluteMaxPrice);
    }, [absoluteMaxPrice]);

    useEffect(() => {
        if (location.state?.autoSearch) {
            setSearchTerm(location.state.autoSearch);
            window.history.replaceState({}, document.title);
        }
    },[location]);

    useEffect(() => {
        setActiveFilters({ brandName: '', categoryName: '', typeName: '' });
    }, [currentLang]);

    useEffect(() => {
        const handleClickOutside = (event) => {
            if (priceRef.current && !priceRef.current.contains(event.target)) {
                setIsPriceOpen(false);
            }
        };
        document.addEventListener('mousedown', handleClickOutside);
        return () => document.removeEventListener('mousedown', handleClickOutside);
    },[]);

    useEffect(() => {
        Object.entries(jobs).forEach(([shopKey, job]) => {
            const prevStatus = prevJobStatusRef.current[shopKey];
            if (job.status === 'done' && prevStatus === 'running') {
                const shop = shops.find(s => s.shop_key === shopKey);
                showToast(t('cosmetics.toast.importDone', { name: shop?.display_name || shopKey, count: job.total }));
                setSortKey('cosmetic_id');
                setSortDir('desc');
                reloadCosmetics();
            }
            if (job.status === 'error' && prevStatus === 'running') {
                showToast(t('cosmetics.toast.importError', { error: job.error }), 'error');
            }
            prevJobStatusRef.current[shopKey] = job.status;
        });
    },[jobs, shops, showToast, reloadCosmetics, t]);

    const columns = useMemo(() =>[
        { key: 'cosmetic_id',   label: t('cosmetics.col.id') },
        {
            key: 'photo',
            label: t('cosmetics.col.photo'),
            render: (val) => val
                ? <img src={`${STATIC_URL}${val.startsWith('/') ? '' : '/'}${val}`} alt="Product" className="table-product-img" />
                : <span className="no-photo">—</span>,
        },
        { key: 'display_name',  label: t('cosmetics.col.name') },
        { key: 'brandName',     label: t('cosmetics.col.brand') },
        { key: 'categoryName',  label: t('cosmetics.col.category') },
        { key: 'typeName',      label: t('cosmetics.col.type') },
        { key: 'price',         label: t('cosmetics.col.price') },
        { key: 'volume',        label: t('cosmetics.col.volume') },
        { key: 'age',           label: t('cosmetics.col.age') },
    ],[t, i18n.language]);

    const filterConfig = useMemo(() =>[
        {
            key: 'brandName',
            label: t('cosmetics.filter.brand'),
            options: Object.values(brandMap).sort().map(v => ({ value: v, text: v })),
        },
        {
            key: 'categoryName',
            label: t('cosmetics.filter.category'),
            options: Object.values(categoryMap).sort().map(v => ({ value: v, text: v })),
        },
        {
            key: 'typeName',
            label: t('cosmetics.filter.type'),
            options: Object.values(typeMap).sort().map(v => ({ value: v, text: v })),
        },
    ],[t, brandMap, categoryMap, typeMap, i18n.language]);

    const handleFilterChange = (key, value) => setActiveFilters(prev => ({ ...prev, [key]: value }));

    const handleReset = () => {
        setActiveFilters({ brandName: '', categoryName: '', typeName: '' });
        setSearchTerm('');
        setPriceLimit(absoluteMaxPrice);
        setSortKey('cosmetic_id');
        setSortDir('desc');
    };

    const handleSortChange = (e) => {
        const lastUnderscore = e.target.value.lastIndexOf('_');
        setSortKey(e.target.value.slice(0, lastUnderscore));
        setSortDir(e.target.value.slice(lastUnderscore + 1));
    };

    const filteredCosmetics = useMemo(() => {
        const s = searchTerm.toLowerCase();
        return cosmetics.filter(c => {
            const matchesSearch =
                c.product_name?.toLowerCase().includes(s) ||
                c.product_name_en?.toLowerCase().includes(s) ||
                c.product_name_kk?.toLowerCase().includes(s);
            const matchesBrand    = !activeFilters.brandName    || c.brandName    === activeFilters.brandName;
            const matchesCategory = !activeFilters.categoryName || c.categoryName === activeFilters.categoryName;
            const matchesType     = !activeFilters.typeName     || c.typeName     === activeFilters.typeName;
            const matchesPrice    = c.price <= priceLimit;
            return matchesSearch && matchesBrand && matchesCategory && matchesType && matchesPrice;
        });
    }, [cosmetics, searchTerm, activeFilters, priceLimit]);

    const sortedCosmetics = useMemo(() => {
        return [...filteredCosmetics].sort((a, b) => {
            const aVal = a[sortKey] ?? '';
            const bVal = b[sortKey] ?? '';
            if (aVal < bVal) return sortDir === 'asc' ? -1 : 1;
            if (aVal > bVal) return sortDir === 'asc' ? 1 : -1;
            return 0;
        });
    }, [filteredCosmetics, sortKey, sortDir]);

    const tableData = useMemo(() => {
        return sortedCosmetics.map(c => ({
            ...c,
            display_name: getLoc(c, 'product_name'),
        }));
    },[sortedCosmetics, getLoc]);

    const openCreateForm = () => {
        setFormData(emptyForm);
        setEditMode(false);
        setPhotoFile(null);
        setIsFormOpen(true);
    };

    const openEditForm = (cosmetic) => {
        setFormData({
            _id:              cosmetic.cosmetic_id,
            product_name:     cosmetic.product_name     || '',
            product_name_en:  cosmetic.product_name_en  || '',
            product_name_kk:  cosmetic.product_name_kk  || '',
            composition:      cosmetic.composition      || '',
            composition_en:   cosmetic.composition_en   || '',
            composition_kk:   cosmetic.composition_kk   || '',
            description:      cosmetic.description      || '',
            description_en:   cosmetic.description_en   || '',
            description_kk:   cosmetic.description_kk   || '',
            usage:            cosmetic.usage            || '',
            usage_en:         cosmetic.usage_en         || '',
            usage_kk:         cosmetic.usage_kk         || '',
            purpose:          cosmetic.purpose          || '',
            purpose_en:       cosmetic.purpose_en       || '',
            purpose_kk:       cosmetic.purpose_kk       || '',
            price:            cosmetic.price            ?? '',
            volume:           cosmetic.volume           ?? '',
            age:              cosmetic.age              ?? '',
            photo:            cosmetic.photo            || '',
            brand_id:         cosmetic.brand_id         ?? '',
            category_id:      cosmetic.category_id      ?? '',
            type_id:          cosmetic.type_id          ?? '',
        });
        setPhotoFile(null);
        setEditMode(true);
        setIsFormOpen(true);
    };

    const handleChange = (field) => (e) => setFormData(prev => ({ ...prev, [field]: e.target.value }));

    const handleSubmit = async (e) => {
        e.preventDefault();
        const { _id, photo, ...rest } = formData;
        const payload = {
            ...rest,
            price:       rest.price      !== '' ? Number(rest.price)      : undefined,
            volume:      rest.volume     !== '' ? Number(rest.volume)     : undefined,
            age:         rest.age        !== '' ? Number(rest.age)        : undefined,
            brand_id:    rest.brand_id   !== '' ? Number(rest.brand_id)   : undefined,
            category_id: rest.category_id !== '' ? Number(rest.category_id) : undefined,
            type_id:     rest.type_id    !== '' ? Number(rest.type_id)    : undefined,
        };
        try {
            if (editMode) {
                if (photoFile) {
                    await adminService.updateCosmeticPhoto(_id, photoFile);
                }
                await updateCosmetic(_id, payload);
                showToast(t('cosmetics.toast.updated'));
            } else {
                await createCosmetic({ ...payload, photo });
                showToast(t('cosmetics.toast.created'));
            }
            setIsFormOpen(false);
            setFormData(emptyForm);
            setPhotoFile(null);
        } catch {
            showToast(t('cosmetics.toast.saveError'), 'error');
        }
    };

    const modalShop = activeModal ? shops.find(s => s.shop_key === activeModal) : null;
    const modalJob  = activeModal ? jobs[activeModal] : null;

    return (
        <div className="page">
            {toast && <div className={`toast ${toast.type}`}>{toast.msg}</div>}

            {activeModal && modalJob && (
                <ImportProgressModal
                    shop={modalShop}
                    job={modalJob}
                    onClose={() => setActiveModal(null)}
                />
            )}

            <div className="table-section shop-section">
                <div className="section-header">
                    <h3>{t('cosmetics.shop.updateDb')}</h3>
                </div>
                <div className="shop-buttons">
                    {shops.map(shop => {
                        const job = jobs[shop.shop_key];
                        const isRunning = job?.status === 'running';
                        const isSynced = shop.is_synchronized || job?.status === 'done';
                        const hasJob    = !!job;
                        return (
                            <div key={shop.shop_key} className="shop-card">
                                <div className="shop-card-logo">
                                    {shop.photo
                                        ? <img src={`${STATIC_URL}${shop.photo}`} alt={shop.display_name} className="shop-logo-img" />
                                        : <div className="shop-logo-placeholder">{shop.display_name?.slice(0, 2).toUpperCase()}</div>
                                    }
                                </div>
                                <div className="shop-card-info">
                                    <span className="shop-name">{shop.display_name}</span>
                                    {isSynced
                                        ? <span className="shop-synced-badge">{t('cosmetics.shop.synchronized')}</span>
                                        : <span className="shop-count">{t('cosmetics.shop.newProducts', { count: shop.product_count })}</span>
                                    }
                                </div>

                                {hasJob && !isSynced && (
                                    <div className="shop-progress">
                                        <ProgressBar progress={job.progress} status={job.status} />
                                        {job.status === 'error' && (
                                            <span className="shop-status-error">{job.error}</span>
                                        )}
                                    </div>
                                )}

                                <div className="shop-card-actions">
                                    <button
                                        className="shop-import-btn"
                                        disabled={isRunning || isSynced}
                                        onClick={() => {
                                            if (job?.status === 'error') clearJob(shop.shop_key);
                                            startImport(shop.shop_key);
                                        }}
                                    >
                                        {isSynced ? t('cosmetics.shop.synchronized') : isRunning ? t('cosmetics.shop.importing') : t('cosmetics.shop.importBtn')}
                                    </button>

                                    {hasJob && !isSynced && (
                                        <button
                                            className="shop-view-btn"
                                            onClick={() => setActiveModal(shop.shop_key)}
                                            title={t('cosmetics.shop.progressBtn')}
                                        >
                                            <Eye size={14} />
                                            <span>{t('cosmetics.shop.progressBtn')}</span>
                                        </button>
                                    )}
                                </div>
                            </div>
                        );
                    })}
                </div>
            </div>

            <div className="table-section">
                <div className="section-header">
                    <h3>{t('cosmetics.pageTitle')}</h3>
                    <span className="count-badge">{t('common.found')}: {tableData.length}</span>
                </div>

                {!isFormOpen && (
                    <div style={{ padding: '0 20px' }}>
                        <button className="add-btn" onClick={openCreateForm}>
                            <Plus size={16} /> {t('cosmetics.addBtn')}
                        </button>
                    </div>
                )}

                   {isFormOpen && (
                    <div className="add-form-container">
                        <h4>{editMode ? t('cosmetics.form.editTitle') : t('cosmetics.form.newTitle')}</h4>
                        <form onSubmit={handleSubmit} className="add-city-form">
                            <div className="brands-form-grid">
                                {/* Russian */}
                                <div className="brands-form-section">
                                    <p className="brands-form-section-label">{t('brands.form.sectionRu')}</p>
                                    <div className="form-inputs">
                                        <input type="text" placeholder={t('cosmetics.form.namePlaceholder')} value={formData.product_name} onChange={handleChange('product_name')} required />
                                        <textarea rows={2} placeholder={t('cosmetics.form.compositionPlaceholder')} value={formData.composition} onChange={handleChange('composition')} />
                                        <textarea rows={2} placeholder={t('cosmetics.form.descriptionPlaceholder')} value={formData.description} onChange={handleChange('description')} />
                                        <textarea rows={2} placeholder={t('cosmetics.form.usagePlaceholder')} value={formData.usage} onChange={handleChange('usage')} />
                                        <textarea rows={2} placeholder={t('cosmetics.form.purposePlaceholder')} value={formData.purpose} onChange={handleChange('purpose')} />
                                    </div>
                                </div>
                                {/* English */}
                                <div className="brands-form-section">
                                    <p className="brands-form-section-label">{t('brands.form.sectionEn')}</p>
                                    <div className="form-inputs">
                                        <input type="text" placeholder="Product name (EN)" value={formData.product_name_en} onChange={handleChange('product_name_en')} />
                                        <textarea rows={2} placeholder="Composition (EN)" value={formData.composition_en} onChange={handleChange('composition_en')} />
                                        <textarea rows={2} placeholder="Description (EN)" value={formData.description_en} onChange={handleChange('description_en')} />
                                        <textarea rows={2} placeholder="Usage (EN)" value={formData.usage_en} onChange={handleChange('usage_en')} />
                                        <textarea rows={2} placeholder="Purpose (EN)" value={formData.purpose_en} onChange={handleChange('purpose_en')} />
                                    </div>
                                </div>
                                {/* Kazakh */}
                                <div className="brands-form-section">
                                    <p className="brands-form-section-label">{t('brands.form.sectionKk')}</p>
                                    <div className="form-inputs">
                                        <input type="text" placeholder="Атауы (KK)" value={formData.product_name_kk} onChange={handleChange('product_name_kk')} />
                                        <textarea rows={2} placeholder="Құрамы (KK)" value={formData.composition_kk} onChange={handleChange('composition_kk')} />
                                        <textarea rows={2} placeholder="Сипаттама (KK)" value={formData.description_kk} onChange={handleChange('description_kk')} />
                                        <textarea rows={2} placeholder="Қолдану (KK)" value={formData.usage_kk} onChange={handleChange('usage_kk')} />
                                        <textarea rows={2} placeholder="Мақсаты (KK)" value={formData.purpose_kk} onChange={handleChange('purpose_kk')} />
                                    </div>
                                </div>
                            </div>

                            {/* Numeric + dropdowns row */}
                            <div className="cosmetic-meta-row">
                                <div className="form-inputs">
                                    <label className="meta-label">{t('cosmetics.form.priceLabel')}</label>
                                    <input type="number" placeholder={t('cosmetics.form.priceLabel')} value={formData.price} onChange={handleChange('price')} required min="0" />
                                </div>
                                <div className="form-inputs">
                                    <label className="meta-label">{t('cosmetics.form.volumeLabel')}</label>
                                    <input type="number" placeholder={t('cosmetics.form.volumeLabel')} value={formData.volume} onChange={handleChange('volume')} min="0" />
                                </div>
                                <div className="form-inputs">
                                    <label className="meta-label">{t('cosmetics.form.ageLabel')}</label>
                                    <input type="number" placeholder={t('cosmetics.form.ageLabel')} value={formData.age} onChange={handleChange('age')} min="0" />
                                </div>
                                <div className="form-inputs">
                                    <label className="meta-label">{t('cosmetics.form.photoLabel')}</label>
                                    {editMode ? (
                                        <div className="photo-upload-wrap">
                                            {formData.photo && !photoFile && (
                                                <img src={`${STATIC_URL}${formData.photo}`} alt="preview" className="photo-upload-preview" />
                                            )}
                                            {photoFile && (
                                                <img src={URL.createObjectURL(photoFile)} alt="preview" className="photo-upload-preview" />
                                            )}
                                            <input
                                                type="file"
                                                accept="image/*"
                                                onChange={e => setPhotoFile(e.target.files[0] || null)}
                                            />
                                        </div>
                                    ) : (
                                        <input type="text" placeholder="/static/photo.jpg" value={formData.photo} onChange={handleChange('photo')} required />
                                    )}
                                </div>
                                <div className="form-inputs">
                                    <label className="meta-label">{t('cosmetics.form.brandLabel')}</label>
                                    <select value={formData.brand_id} onChange={handleChange('brand_id')} required>
                                        <option value="">{t('cosmetics.form.select')}</option>
                                        {brands.map(b => (
                                            <option key={b.brand_id} value={b.brand_id}>{b.brand_name}</option>
                                        ))}
                                    </select>
                                </div>
                                <div className="form-inputs">
                                    <label className="meta-label">{t('cosmetics.form.categoryLabel')}</label>
                                    <select value={formData.category_id} onChange={handleChange('category_id')}>
                                        <option value="">{t('cosmetics.form.select')}</option>
                                        {categories.map(c => (
                                            <option key={c.category_id} value={c.category_id}>{c.category_name}</option>
                                        ))}
                                    </select>
                                </div>
                                <div className="form-inputs">
                                    <label className="meta-label">{t('cosmetics.form.typeLabel')}</label>
                                    <select value={formData.type_id} onChange={handleChange('type_id')}>
                                        <option value="">{t('cosmetics.form.select')}</option>
                                        {types.map(ty => (
                                            <option key={ty.type_id} value={ty.type_id}>{ty.type_name}</option>
                                        ))}
                                    </select>
                                </div>
                            </div>

                            <div className="form-actions">
                                <button type="submit" className="save-btn">
                                    <Check size={16} /> {editMode ? t('common.save') : t('common.create')}
                                </button>
                                <button type="button" className="cancel-btn" onClick={() => setIsFormOpen(false)}>
                                    {t('common.cancel')}
                                </button>
                            </div>
                        </form>
                    </div>
                )}

                <div className="table-controls" style={{ flexWrap: 'nowrap' }}>
                    <SearchBar value={searchTerm} onChange={setSearchTerm} placeholder={t('cosmetics.searchPlaceholder')} />

                    <FilterBar filters={filterConfig} activeFilters={activeFilters} onChange={handleFilterChange} onReset={handleReset}>

                        <select
                            className="filter-select"
                            value={`${sortKey}_${sortDir}`}
                            onChange={handleSortChange}
                        >
                            {SORT_OPTIONS.map(o => (
                                <option key={o.value} value={o.value}>{o.label}</option>
                            ))}
                        </select>

                        <div className="price-filter-wrapper" ref={priceRef}>
                            <button
                                type="button"
                                className="filter-select"
                                onClick={() => setIsPriceOpen(!isPriceOpen)}
                                style={{ textAlign: 'left' }}
                            >
                                {t('cosmetics.price')}
                            </button>

                            {isPriceOpen && (
                                <div className="price-dropdown">
                                    <div className="price-info">
                                        <span>{t('cosmetics.priceTo')}</span>
                                        <strong>{priceLimit.toLocaleString()} ₸</strong>
                                    </div>
                                    <input
                                        type="range"
                                        min="0"
                                        max={absoluteMaxPrice}
                                        step="100"
                                        value={priceLimit}
                                        onChange={(e) => setPriceLimit(Number(e.target.value))}
                                        className="price-range-slider"
                                    />
                                </div>
                            )}
                        </div>
                    </FilterBar>
                </div>

                {loading ? (
                    <div className="loading-spinner">{t('common.loading')}</div>
                ) : (
                    <DataTable
                        key={`${sortKey}_${sortDir}`}
                        idKey="cosmetic_id"
                        columns={columns}
                        data={tableData}
                        onDelete={deleteCosmetic}
                        onEdit={openEditForm}
                    />
                )}
            </div>
        </div>
    );
}
