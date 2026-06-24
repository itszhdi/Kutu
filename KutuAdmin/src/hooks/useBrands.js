import { useState, useEffect, useCallback } from 'react';
import i18next from 'i18next';
import { adminService } from '../api/adminService';
import { useConfirm } from '../Components/ConfirmModal/ConfirmModal';

export function useBrands() {
    const confirm = useConfirm();
    const [brands, setBrands] = useState([]);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState(null);

    const loadData = useCallback(async () => {
        try {
            setLoading(true);
            const data = await adminService.getAllBrands();
            setBrands(data);
        } catch (e) {
            setError(e);
        } finally {
            setLoading(false);
        }
    }, []);

    useEffect(() => { loadData(); }, [loadData]);

    const createBrand = async (data) => {
        await adminService.createBrand(data);
        await loadData();
    };

    const updateBrand = async (id, data) => {
        await adminService.updateBrand(id, data);
        await loadData();
    };

    const deleteBrand = async (id) => {
        if (!await confirm(i18next.t('brands.confirm.delete'))) return;
        try {
            await adminService.deleteBrand(id);
            await loadData();
        } catch (e) {
            alert(i18next.t('brands.error.deleteFailed'));
        }
    };

    return { brands, loading, error, createBrand, updateBrand, deleteBrand };
}
