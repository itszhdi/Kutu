import { useState, useEffect, useCallback } from 'react';
import { useTranslation } from 'react-i18next';
import i18next from 'i18next';
import { adminService } from '../api/adminService';
import { useConfirm } from '../Components/ConfirmModal/ConfirmModal';

export function useReviews() {
    const confirm = useConfirm();
    const { i18n } = useTranslation();
    const lang = i18n.language?.split('-')[0] || 'ru';
    const [reviews, setReviews] = useState([]);
    const [cosmetics, setCosmetics] = useState([]);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState(null);

    const loadData = useCallback(async () => {
        try {
            setLoading(true);
            const [reviewsData, cosmeticsData] = await Promise.all([
                adminService.getAllReviews(),
                adminService.getAllCosmetics(),
            ]);
            setReviews(reviewsData);
            setCosmetics(cosmeticsData);
        } catch (e) {
            console.error('Reviews load error:', e);
            setError(e);
        } finally {
            setLoading(false);
        }
    }, [lang]);

    useEffect(() => { loadData(); }, [loadData]);

    const deleteReview = async (id) => {
        if (!await confirm(i18next.t('reviews.confirm.delete'))) return;
        try {
            await adminService.deleteReview(id);
            await loadData();
        } catch (e) {
            alert(i18next.t('reviews.error.deleteFailed'));
        }
    };

    return { reviews, cosmetics, loading, error, deleteReview };
}
