import { useState, useEffect, useCallback, useRef } from 'react';
import { useTranslation } from 'react-i18next';
import { adminService } from '../api/adminService';

export function useShopImport() {
    const [shops, setShops] = useState([]);
    const [jobs, setJobs] = useState({});
    const pollRefs = useRef({});
    const { i18n } = useTranslation();

    useEffect(() => {
        adminService.getShops().then(setShops).catch(console.error);
    }, [i18n.language]);

    const startImport = useCallback(async (shopKey) => {
        try {
            const { job_id, total } = await adminService.startShopImport(shopKey);
            setJobs(prev => ({
                ...prev,
                [shopKey]: { jobId: job_id, status: 'running', progress: 0, imported: 0, total, items: [], error: null },
            }));

            const interval = setInterval(async () => {
                try {
                    const status = await adminService.getImportStatus(job_id);
                    setJobs(prev => ({
                        ...prev,
                        [shopKey]: {
                            jobId: job_id,
                            status: status.status,
                            progress: status.percentage,
                            imported: status.imported,
                            total: status.total,
                            items: status.items || [],
                            error: status.error || null,
                        },
                    }));
                    if (status.status === 'done' || status.status === 'error') {
                        clearInterval(interval);
                        delete pollRefs.current[shopKey];
                    }
                } catch (e) {
                    clearInterval(interval);
                    delete pollRefs.current[shopKey];
                    setJobs(prev => ({ ...prev, [shopKey]: { ...prev[shopKey], status: 'error', error: e.message } }));
                }
            }, 400);

            pollRefs.current[shopKey] = interval;
        } catch (e) {
            setJobs(prev => ({ ...prev, [shopKey]: { status: 'error', error: e.message, progress: 0, imported: 0, total: 0, items: [] } }));
        }
    }, []);

    const clearJob = useCallback((shopKey) => {
        setJobs(prev => {
            const next = { ...prev };
            delete next[shopKey];
            return next;
        });
    }, []);

    return { shops, jobs, startImport, clearJob };
}
