import { useState, useEffect, useCallback } from 'react';
import i18next from 'i18next';
import { useTranslation } from 'react-i18next';
import { adminService } from '../api/adminService';
import { useConfirm } from '../Components/ConfirmModal/ConfirmModal';

export function useCosmetics() {
    const confirm = useConfirm();
    const { i18n } = useTranslation();
    const currentLang = i18n.language?.split('-')[0] || 'ru';

    const [cosmetics, setCosmetics] = useState([]);
    const [brandMap, setBrandMap] = useState({});
    const [typeMap, setTypeMap] = useState({});
    const [categoryMap, setCategoryMap] = useState({});
    const [brands, setBrands] = useState([]);
    const [types, setTypes] = useState([]);
    const [categories, setCategories] = useState([]);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState(null);

    const loadData = useCallback(async () => {
        try {
            setLoading(true);
            const [raw, brands, types, categories] = await Promise.all([
                adminService.getAllCosmetics(),
                adminService.getAllBrands(),
                adminService.getAllTypes(),
                adminService.getAllCategories(),
            ]);

            const bMap = Object.fromEntries(brands.map(b => [b.brand_id, b.brand_name]));
            const tMap = Object.fromEntries(types.map(t => {
                const name =
                    (currentLang === 'en' && t.type_name_en) ? t.type_name_en :
                    (currentLang === 'kk' && t.type_name_kk) ? t.type_name_kk :
                    t.type_name || '';
                return [t.type_id, name];
            }));
            // categories come from the public endpoint which already applies Accept-Language server-side
            const cMap = Object.fromEntries(categories.map(c => [c.category_id, c.category_name]));

            const enriched = raw.map(c => ({
                ...c,
                brandName:    bMap[c.brand_id]    ?? i18next.t('cosmetics.fallback.brand', { id: c.brand_id }),
                typeName:     tMap[c.type_id]      ?? (c.type_id ? i18next.t('cosmetics.fallback.type', { id: c.type_id }) : '—'),
                categoryName: cMap[c.category_id]  ?? (c.category_id ? i18next.t('cosmetics.fallback.category', { id: c.category_id }) : '—'),
            }));

            setBrandMap(bMap);
            setTypeMap(tMap);
            setCategoryMap(cMap);
            setBrands(brands);
            setTypes(types);
            setCategories(categories);
            setCosmetics(enriched);
        } catch (e) {
            console.error('Cosmetics load error:', e);
            setError(e);
        } finally {
            setLoading(false);
        }
    }, [currentLang]);

    useEffect(() => { loadData(); }, [loadData]);

    const deleteCosmetic = async (id) => {
        if (!await confirm(i18next.t('cosmetics.confirm.delete'))) return;
        try {
            await adminService.deleteCosmetic(id);
            await loadData();
        } catch (e) {
            alert(i18next.t('cosmetics.error.deleteFailed'));
        }
    };

    const createCosmetic = async (data) => {
        await adminService.createCosmetic(data);
        await loadData();
    };

    const updateCosmetic = async (id, data) => {
        await adminService.updateCosmetic(id, data);
        await loadData();
    };

    return { cosmetics, brandMap, typeMap, categoryMap, brands, types, categories, loading, error, deleteCosmetic, createCosmetic, updateCosmetic, reloadCosmetics: loadData };
}
