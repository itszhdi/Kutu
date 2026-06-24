import React, { useState, useEffect, useMemo } from 'react';
import { useLocation, useNavigate } from 'react-router-dom';
import { useTranslation } from 'react-i18next';
import { useUsers } from '../../hooks/useUsers';

import DataTable from '../../Components/Table/DataTable';
import SearchBar from '../../Components/Widget/SearchBar/SearchBar';
import FilterBar from '../../Components/Widget/FilterBar/FilterBar';

import './UserStats.css';

const BoolBadge = ({ value, trueLabel, falseLabel }) => (
    <span className={`badge ${value ? 'ACTIVE' : 'INACTIVE'}`}>
        {value ? trueLabel : falseLabel}
    </span>
);

export default function UserStats() {
    const { users, toggleBlock, deleteUser } = useUsers();
    const { t } = useTranslation();
    const location = useLocation();
    const navigate = useNavigate();
    const [searchTerm, setSearchTerm] = useState('');
    const [activeFilters, setActiveFilters] = useState({ active: '', verified: '', sex: '' });

    useEffect(() => {
        if (location.state?.autoSearch) {
            setSearchTerm(location.state.autoSearch);
            window.history.replaceState({}, document.title);
        }
    }, [location]);

    const columns = useMemo(() => [
        { key: 'user_id',    label: t('users.col.id') },
        { key: 'username',   label: t('users.col.username') },
        { key: 'email',      label: t('users.col.email') },
        {
            key: 'birth_date',
            label: t('users.col.birthDate'),
            render: (val) => val ? new Date(val).toLocaleDateString('en-GB').replace(/\//g, '.') : '—',
        },
        {
            key: 'sex',
            label: t('users.col.sex'),
            render: (val) => {
                if (val === 'Мужской') return t('users.filter.male');
                if (val === 'Женский') return t('users.filter.female');
                return val || '—';
            },
        },
        {
            key: 'active',
            label: t('users.col.active'),
            render: (val) => <BoolBadge value={val} trueLabel={t('users.status.active')} falseLabel={t('users.status.inactive')} />,
        },
        {
            key: 'verified',
            label: t('users.col.verified'),
            render: (val) => <BoolBadge value={val} trueLabel={t('users.status.verified')} falseLabel={t('users.status.notVerified')} />,
        },
    ], [t]);

    const filterConfig = useMemo(() => [
        {
            key: 'active',
            label: t('users.filter.status'),
            options: [
                { value: 'true',  text: t('users.status.active') },
                { value: 'false', text: t('users.status.inactive') },
            ],
        },
        {
            key: 'verified',
            label: t('users.filter.verification'),
            options: [
                { value: 'true',  text: t('users.status.verified') },
                { value: 'false', text: t('users.status.notVerified') },
            ],
        },
        {
            key: 'sex',
            label: t('users.filter.sex'),
            options: [
                { value: 'Мужской', text: t('users.filter.male') },
                { value: 'Женский', text: t('users.filter.female') },
            ],
        },
    ], [t]);

    const handleFilterChange = (key, value) => {
        setActiveFilters(prev => ({ ...prev, [key]: value }));
    };

    const handleReset = () => {
        setActiveFilters({ active: '', verified: '', sex: '' });
        setSearchTerm('');
    };

    const filteredUsers = useMemo(() => {
        return users.filter(user => {
            const s = searchTerm.toLowerCase();
            const matchesSearch =
                user.username?.toLowerCase().includes(s) ||
                user.email?.toLowerCase().includes(s);

            const matchesActive =
                !activeFilters.active ||
                String(user.active) === activeFilters.active;

            const matchesVerified =
                !activeFilters.verified ||
                String(user.verified) === activeFilters.verified;

            const matchesSex =
                !activeFilters.sex ||
                user.sex?.toLowerCase() === activeFilters.sex.toLowerCase();

            return matchesSearch && matchesActive && matchesVerified && matchesSex;
        });
    }, [users, searchTerm, activeFilters]);

    return (
        <div className="page">
            <div className="table-section">
                <div className="section-header">
                    <h3>{t('users.pageTitle')}</h3>
                    <span className="count-badge">{t('common.found')}: {filteredUsers.length}</span>
                </div>
                <div className="table-controls">
                    <SearchBar
                        value={searchTerm}
                        onChange={setSearchTerm}
                        placeholder={t('users.searchPlaceholder')}
                    />
                    <FilterBar
                        filters={filterConfig}
                        activeFilters={activeFilters}
                        onChange={handleFilterChange}
                        onReset={handleReset}
                    />
                </div>
                <DataTable
                    idKey="user_id"
                    columns={columns}
                    data={filteredUsers}
                    onBlock={toggleBlock}
                    onDelete={deleteUser}
                    onRowClick={(user) => navigate(`/users/${user.user_id}`)}
                />
            </div>
        </div>
    );
}
