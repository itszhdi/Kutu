import { useState, useEffect, useCallback } from 'react';
import { adminService } from '../api/adminService';

export function useAppData() {
    const [articles, setArticles] = useState([]);
    const [policies, setPolicies] = useState([]);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState(null);

    const loadData = useCallback(async () => {
        try {
            setLoading(true);
            const [arts, pols] = await Promise.all([
                adminService.getAllArticles(),
                adminService.getAllPolicies(),
            ]);
            setArticles(arts);
            setPolicies(pols);
        } catch (e) {
            console.error('Ошибка загрузки данных приложения:', e);
            setError(e);
        } finally {
            setLoading(false);
        }
    }, []);

    useEffect(() => { loadData(); }, [loadData]);

    const createArticle = async (data) => {
        await adminService.createArticle(data);
        const arts = await adminService.getAllArticles();
        setArticles(arts);
    };

    const updatePolicy = async (id, data) => {
        await adminService.updatePolicy(id, data);
        const pols = await adminService.getAllPolicies();
        setPolicies(pols);
    };

    const updateArticle = async (id, data) => {
        await adminService.updateArticle(id, data);
        const arts = await adminService.getAllArticles();
        setArticles(arts);
    };

    return { articles, policies, loading, error, createArticle, updatePolicy, updateArticle };
}
