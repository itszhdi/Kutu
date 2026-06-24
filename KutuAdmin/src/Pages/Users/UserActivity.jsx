import React from 'react';
import { useParams, useNavigate } from 'react-router-dom';
import { useTranslation } from 'react-i18next';
import { useUserActivity } from '../../hooks/useUserActivity';
import { ArrowLeft, Heart, Star, Droplets, Plus, Clock } from 'lucide-react';
import './UserActivity.css';

const KIND_ICON = {
    like:        <Heart size={16} />,
    review:      <Star size={16} />,
    care:        <Droplets size={16} />,
    own_product: <Plus size={16} />,
    activity:    <Clock size={16} />,
};

const KIND_COLOR = {
    like:        'kind-like',
    review:      'kind-review',
    care:        'kind-care',
    own_product: 'kind-own',
    activity:    'kind-activity',
};

function formatTs(ts) {
    if (!ts) return '—';
    try {
        const d = new Date(ts);
        const date = d.toLocaleDateString('en-GB').replace(/\//g, '.');
        const time = d.toLocaleTimeString('en-GB', { hour: '2-digit', minute: '2-digit' });
        return `${date} ${time}`;
    } catch {
        return ts;
    }
}

export default function UserActivity() {
    const { userId } = useParams();
    const navigate = useNavigate();
    const { t } = useTranslation();
    const { user, feed, loading, error } = useUserActivity(userId);

    if (loading) {
        return (
            <div className="page">
                <div style={{ padding: '40px', textAlign: 'center', color: 'var(--text-muted)' }}>
                    {t('common.loading')}
                </div>
            </div>
        );
    }

    if (error || !user) {
        return (
            <div className="page">
                <button className="back-btn" onClick={() => navigate('/users')}>
                    <ArrowLeft size={16} /> {t('users.activity.backShort')}
                </button>
                <div style={{ padding: '40px', textAlign: 'center', color: 'var(--accent-red)' }}>
                    {t('users.activity.notFound')}
                </div>
            </div>
        );
    }

    return (
        <div className="page">
            <button className="back-btn" onClick={() => navigate('/users')}>
                <ArrowLeft size={16} /> {t('users.activity.back')}
            </button>

            <div className="user-profile-card">
                <div className="user-profile-info">
                    <h2 className="user-profile-name">{user.username || user.email}</h2>
                    <span className="user-profile-email">{user.email}</span>
                    <div className="user-profile-badges">
                        <span className={`badge ${user.active ? 'ACTIVE' : 'INACTIVE'}`}>
                            {user.active ? t('users.status.active') : t('users.status.blocked')}
                        </span>
                        <span className={`badge ${user.verified ? 'ACTIVE' : 'INACTIVE'}`}>
                            {user.verified ? t('users.status.verified') : t('users.status.notVerified')}
                        </span>
                    </div>
                </div>
                <div className="user-profile-stats">
                    <div className="stat-chip"><Heart size={14} />{t('users.activity.likes', { count: user.likes_count })}</div>
                    <div className="stat-chip"><Star size={14} />{t('users.activity.reviews', { count: user.reviews_count })}</div>
                    <div className="stat-chip"><Droplets size={14} />{t('users.activity.care', { count: user.care_count })}</div>
                    <div className="stat-chip"><Plus size={14} />{t('users.activity.ownProducts', { count: user.own_products_count })}</div>
                    <div className="stat-chip"><Clock size={14} />{t('users.activity.actions', { count: user.activities_count })}</div>
                </div>
            </div>

            <div className="activity-feed-section">
                <h3 className="activity-feed-title">{t('users.activity.feedTitle')}</h3>
                {feed.length === 0 ? (
                    <div className="activity-empty">{t('users.activity.noActivity')}</div>
                ) : (
                    <div className="activity-feed">
                        {feed.map((item, idx) => (
                            <div key={idx} className="activity-item">
                                <div className={`activity-icon ${KIND_COLOR[item.kind] || ''}`}>
                                    {KIND_ICON[item.kind] || <Clock size={16} />}
                                </div>
                                <div className="activity-content">
                                    <p className="activity-detail">{item.detail}</p>
                                    <span className="activity-time">{formatTs(item.timestamp)}</span>
                                </div>
                            </div>
                        ))}
                    </div>
                )}
            </div>
        </div>
    );
}
