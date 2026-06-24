import React, { useState, useMemo, useCallback } from 'react';
import { useTranslation } from 'react-i18next';
import { useBrands } from '../../hooks/useBrands';

import DataTable from '../../Components/Table/DataTable';
import SearchBar from '../../Components/Widget/SearchBar/SearchBar';
import { Plus, Check } from 'lucide-react';

import './BrandsStats.css';

const emptyForm = {
    _id:            null,
    brand_name:     '',
    country:        '',
    country_en:     '',
    country_kk:     '',
    address:        '',
    address_en:     '',
    address_kk:     '',
    description:    '',
    description_en: '',
    description_kk: '',
};

export default function BrandsStats() {
    const { brands, loading, createBrand, updateBrand, deleteBrand } = useBrands();
    const { t, i18n } = useTranslation();
    
    const [searchTerm, setSearchTerm] = useState('');
    const [isFormOpen, setIsFormOpen] = useState(false);
    const[editMode, setEditMode] = useState(false);
    const [formData, setFormData] = useState(emptyForm);

    const currentLang = i18n.language?.split('-')[0] || 'ru';

    const getLoc = useCallback((item, baseKey) => {
        if (!item) return '';
        if (currentLang === 'en' && item[`${baseKey}_en`]) return item[`${baseKey}_en`];
        if (currentLang === 'kk' && item[`${baseKey}_kk`]) return item[`${baseKey}_kk`];
        return item[baseKey] || '';
    }, [currentLang]);

    const filteredBrands = useMemo(() => {
        const term = searchTerm.toLowerCase();
        return brands.filter(b =>
            b.brand_name?.toLowerCase().includes(term) ||
            b.country?.toLowerCase().includes(term) ||
            b.description?.toLowerCase().includes(term)
        );
    }, [brands, searchTerm]);

    const tableData = useMemo(() => {
        return filteredBrands.map(b => ({
            ...b,
            display_country: getLoc(b, 'country'),
            display_address: getLoc(b, 'address'),
            display_description: getLoc(b, 'description'),
        }));
    },[filteredBrands, getLoc]);

    const columns = useMemo(() =>[
        { key: 'brand_id',            label: t('brands.col.id') },
        { key: 'brand_name',          label: t('brands.col.name') },
        { key: 'display_country',     label: t('brands.col.country') },
        { key: 'display_address',     label: t('brands.col.address') },
        { key: 'display_description', label: t('brands.col.description') },
    ], [t]);

    const openCreateForm = () => {
        setFormData(emptyForm);
        setEditMode(false);
        setIsFormOpen(true);
    };

    const openEditForm = (brand) => {
        setFormData({
            _id:            brand.brand_id,
            brand_name:     brand.brand_name     || '',
            country:        brand.country        || '',
            country_en:     brand.country_en     || '',
            country_kk:     brand.country_kk     || '',
            address:        brand.address        || '',
            address_en:     brand.address_en     || '',
            address_kk:     brand.address_kk     || '',
            description:    brand.description    || '',
            description_en: brand.description_en || '',
            description_kk: brand.description_kk || '',
        });
        setEditMode(true);
        setIsFormOpen(true);
    };

    const handleChange = (field) => (e) =>
        setFormData(prev => ({ ...prev, [field]: e.target.value }));

    const handleSubmit = async (e) => {
        e.preventDefault();
        const { _id, ...payload } = formData;
        try {
            if (editMode) {
                await updateBrand(_id, payload);
            } else {
                await createBrand(payload);
            }
            setIsFormOpen(false);
        } catch {
            alert(t('brands.error.saveFailed'));
        }
    };

    return (
        <div className="page">
            <div className="table-section">
                <div className="section-header">
                    <h3>{t('brands.pageTitle')}</h3>
                    <span className="count-badge">{t('common.found')}: {brands.length}</span>
                </div>

                {!isFormOpen && (
                    <div style={{ padding: '0 20px' }}>
                        <button className="add-btn" onClick={openCreateForm}>
                            <Plus size={16} /> {t('brands.addBtn')}
                        </button>
                    </div>
                )}

                {isFormOpen && (
                    <div className="add-form-container">
                        <h4>{editMode ? t('brands.form.editTitle', { name: formData.brand_name }) : t('brands.form.newTitle')}</h4>
                        <form onSubmit={handleSubmit} className="add-city-form">
                            <div className="brands-form-grid">
                                <div className="brands-form-section">
                                    <p className="brands-form-section-label">{t('brands.form.sectionRu')}</p>
                                    <div className="form-inputs">
                                        <input type="text" placeholder={t('brands.form.namePlaceholder')} value={formData.brand_name} onChange={handleChange('brand_name')} required />
                                        <input type="text" placeholder={t('brands.form.countryPlaceholder')} value={formData.country} onChange={handleChange('country')} />
                                        <input type="text" placeholder={t('brands.form.addressPlaceholder')} value={formData.address} onChange={handleChange('address')} />
                                        <input type="text" placeholder={t('brands.form.descriptionPlaceholder')} value={formData.description} onChange={handleChange('description')} />
                                    </div>
                                </div>

                                <div className="brands-form-section">
                                    <p className="brands-form-section-label">{t('brands.form.sectionEn')}</p>
                                    <div className="form-inputs">
                                        <input type="text" placeholder={t('brands.form.countryEnPlaceholder')} value={formData.country_en} onChange={handleChange('country_en')} />
                                        <input type="text" placeholder={t('brands.form.addressEnPlaceholder')} value={formData.address_en} onChange={handleChange('address_en')} />
                                        <input type="text" placeholder={t('brands.form.descriptionEnPlaceholder')} value={formData.description_en} onChange={handleChange('description_en')} />
                                    </div>
                                </div>

                                <div className="brands-form-section">
                                    <p className="brands-form-section-label">{t('brands.form.sectionKk')}</p>
                                    <div className="form-inputs">
                                        <input type="text" placeholder={t('brands.form.countryKkPlaceholder')} value={formData.country_kk} onChange={handleChange('country_kk')} />
                                        <input type="text" placeholder={t('brands.form.addressKkPlaceholder')} value={formData.address_kk} onChange={handleChange('address_kk')} />
                                        <input type="text" placeholder={t('brands.form.descriptionKkPlaceholder')} value={formData.description_kk} onChange={handleChange('description_kk')} />
                                    </div>
                                </div>
                            </div>

                            <div className="form-actions">
                                <button type="submit" className="save-btn">
                                    <Check size={16} /> {editMode ? t('common.update') : t('common.create')}
                                </button>
                                <button type="button" className="cancel-btn" onClick={() => setIsFormOpen(false)}>
                                    {t('common.cancel')}
                                </button>
                            </div>
                        </form>
                    </div>
                )}

                <div className="table-controls">
                    <SearchBar
                        value={searchTerm}
                        onChange={setSearchTerm}
                        placeholder={t('brands.searchPlaceholder')}
                    />
                </div>

                {loading ? (
                    <div style={{ padding: '40px', textAlign: 'center', color: 'var(--text-muted)' }}>{t('common.loading')}</div>
                ) : (
                    <DataTable
                        idKey="brand_id"
                        columns={columns}
                        data={tableData}
                        onDelete={deleteBrand}
                        onEdit={openEditForm}
                    />
                )}
            </div>
        </div>
    );
}