import { useState, useEffect, useCallback } from 'react';
import { useTranslation } from 'react-i18next';
import { adminService } from '../api/adminService';

export function useUserActivity(userId) {
    const [user, setUser] = useState(null);
    const [feed, setFeed] = useState([]);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState(null);
    const { i18n } = useTranslation();

    const load = useCallback(async () => {
        if (!userId) return;
        try {
            setLoading(true);
            const data = await adminService.getUserActivity(userId);
            setUser(data.user);
            setFeed(data.feed);
        } catch (e) {
            setError(e);
        } finally {
            setLoading(false);
        }
    }, [userId, i18n.language]);

    useEffect(() => { load(); }, [load]);

    return { user, feed, loading, error };
}
