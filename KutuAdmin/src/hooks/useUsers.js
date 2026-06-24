import { useState, useEffect, useCallback } from 'react';
import i18next from 'i18next';
import { adminService } from '../api/adminService';
import { useConfirm } from '../Components/ConfirmModal/ConfirmModal';

export function useUsers() {
    const confirm = useConfirm();
    const [users, setUsers] = useState([]);
    const [loading, setLoading] = useState(true);
    const [error, setError] = useState(null);

    const loadData = useCallback(async () => {
        try {
            setLoading(true);
            const data = await adminService.getAllUsers();
            setUsers(data);
        } catch (e) {
            console.error('Users load error:', e);
            setError(e);
        } finally {
            setLoading(false);
        }
    }, []);

    useEffect(() => {
        loadData();
    }, [loadData]);

    const toggleBlock = async (user) => {
        try {
            await adminService.blockUser(user.user_id);
            await loadData();
        } catch (e) {
            console.error('Block error:', e);
            alert(i18next.t('users.error.blockFailed'));
        }
    };

    const deleteUser = async (id) => {
        if (!await confirm(i18next.t('users.confirm.delete'))) return;
        try {
            await adminService.deleteUser(id);
            await loadData();
        } catch (e) {
            alert(i18next.t('users.error.deleteFailed'));
        }
    };

    return { users, loading, error, toggleBlock, deleteUser };
}
