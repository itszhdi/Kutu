import React, { useEffect, useRef } from 'react';
import { X, CheckCircle, AlertCircle, Loader } from 'lucide-react';
import ProgressBar from '../ProgressBar/ProgressBar';
import { STATIC_URL } from '../../api/axiosConfig';
import './ImportProgressModal.css';

export default function ImportProgressModal({ shop, job, onClose }) {
    const listRef = useRef(null);

    useEffect(() => {
        if (listRef.current) {
            listRef.current.scrollTop = listRef.current.scrollHeight;
        }
    }, [job.items?.length]);
    const getImageSrc = (photoPath) => {
        if (!photoPath) return null;
        if (photoPath.startsWith('http')) return photoPath;
        const separator = photoPath.startsWith('/') ? '' : '/';
        return `${STATIC_URL}${separator}${photoPath}`;
    };

    return (
        <div className="ipm-overlay" onClick={onClose}>
            <div className="ipm-modal" onClick={e => e.stopPropagation()}>

                <div className="ipm-header">
                    <div className="ipm-title-block">
                        <h3 className="ipm-title">Импорт из «{shop?.display_name || 'Магазин'}»</h3>
                        <p className="ipm-subtitle">{job.imported ?? 0} / {job.total ?? 0} товаров</p>
                    </div>
                    <button className="ipm-close" onClick={onClose} aria-label="Закрыть">
                        <X size={18} />
                    </button>
                </div>

                <div className="ipm-progress">
                    <ProgressBar progress={job.progress ?? 0} status={job.status} />
                </div>

                <div className="ipm-list" ref={listRef}>
                    {(job.items ||[]).map((item, i) => {
                        const imgSrc = getImageSrc(item.photo || item.image);
                        
                        return (
                            <div key={item.cosmetic_id ?? i} className="ipm-item">
                                <CheckCircle size={13} className="ipm-item-icon done" />
                                {imgSrc
                                    ? <img src={imgSrc} alt="" className="ipm-item-photo" />
                                    : <div className="ipm-item-photo ipm-item-photo-empty" />
                                }
                                <span className="ipm-item-id">#{item.cosmetic_id}</span>
                                <span className="ipm-item-name">{item.name || item.product_name}</span>
                            </div>
                        );
                    })}

                    {job.status === 'running' && (
                        <div className="ipm-item ipm-item-pending">
                            <Loader size={13} className="ipm-item-icon spinning" />
                            <span>Загрузка...</span>
                        </div>
                    )}

                    {job.status !== 'running' && (job.items ||[]).length === 0 && (
                        <p className="ipm-empty">Нет данных</p>
                    )}
                </div>

                {job.status === 'done' && (
                    <div className="ipm-footer ipm-footer-done">
                        <CheckCircle size={15} />
                        <span>Импорт завершён — добавлено {job.total} товаров</span>
                    </div>
                )}
                {job.status === 'error' && (
                    <div className="ipm-footer ipm-footer-error">
                        <AlertCircle size={15} />
                        <span>Ошибка: {job.error}</span>
                    </div>
                )}
            </div>
        </div>
    );
}