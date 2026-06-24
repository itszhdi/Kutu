import React, { useState, useEffect, useRef } from 'react';
import { useNavigate } from 'react-router-dom';
import { useTranslation } from 'react-i18next';
import { adminService } from '../../api/adminService';
import { Search, User, Package, Tag, BookOpen, X, ArrowRight } from 'lucide-react';
import './GlobalSearch.css';

const EMPTY = { users: [], cosmetics: [], brands: [], articles: [] };

export default function GlobalSearch() {
    const [query, setQuery] = useState('');
    const [results, setResults] = useState(EMPTY);
    const [allData, setAllData] = useState(EMPTY);
    const [isOpen, setIsOpen] = useState(false);
    const navigate = useNavigate();
    const searchRef = useRef(null);
    const { t } = useTranslation();

    useEffect(() => {
        const fetchAll = async () => {
            try {
                const [u, c, b, a] = await Promise.all([
                    adminService.getAllUsers(),
                    adminService.getAllCosmetics(),
                    adminService.getAllBrands(),
                    adminService.getAllArticles(),
                ]);
                setAllData({ users: u, cosmetics: c, brands: b, articles: a });
            } catch (err) {
                console.error('Global search: data load error', err);
            }
        };
        fetchAll();

        const handleClickOutside = (e) => {
            if (searchRef.current && !searchRef.current.contains(e.target)) {
                setIsOpen(false);
            }
        };
        document.addEventListener('mousedown', handleClickOutside);
        return () => document.removeEventListener('mousedown', handleClickOutside);
    }, []);

    useEffect(() => {
        if (query.trim().length < 2) {
            setResults(EMPTY);
            return;
        }

        const q = query.toLowerCase();
        setResults({
            users:     allData.users.filter(u =>
                           u.username?.toLowerCase().includes(q) ||
                           u.email?.toLowerCase().includes(q)
                       ).slice(0, 3),
            cosmetics: allData.cosmetics.filter(c =>
                           c.product_name?.toLowerCase().includes(q)
                       ).slice(0, 3),
            brands:    allData.brands.filter(b =>
                           b.brand_name?.toLowerCase().includes(q)
                       ).slice(0, 3),
            articles:  allData.articles.filter(a =>
                           a.article_name?.toLowerCase().includes(q)
                       ).slice(0, 3),
        });
        setIsOpen(true);
    }, [query, allData]);

    const handleSelect = (path, autoSearch) => {
        setQuery('');
        setIsOpen(false);
        navigate(path, { state: { autoSearch } });
    };

    const hasResults =
        results.users.length > 0 ||
        results.cosmetics.length > 0 ||
        results.brands.length > 0 ||
        results.articles.length > 0;

    return (
        <div className="global-search-container" ref={searchRef}>
            <div className={`search-input-wrapper ${isOpen ? 'active' : ''}`}>
                <Search className="search-icon" size={20} />
                <input
                    type="text"
                    placeholder={t('search.placeholder')}
                    value={query}
                    onChange={(e) => setQuery(e.target.value)}
                    onFocus={() => query.length >= 2 && setIsOpen(true)}
                />
                {query && <X className="clear-icon" size={18} onClick={() => setQuery('')} />}
            </div>

            {isOpen && query.length >= 2 && (
                <div className="search-dropdown">
                    {hasResults ? (
                        <>
                            <SearchGroup
                                title={t('search.users')} icon={<User size={16} />}
                                items={results.users} labelKey="username"
                                onSelect={(item) => handleSelect('/users', item.username)}
                            />
                            <SearchGroup
                                title={t('search.cosmetics')} icon={<Package size={16} />}
                                items={results.cosmetics} labelKey="product_name"
                                onSelect={(item) => handleSelect('/cosmetics', item.product_name)}
                            />
                            <SearchGroup
                                title={t('search.brands')} icon={<Tag size={16} />}
                                items={results.brands} labelKey="brand_name"
                                onSelect={(item) => handleSelect('/brands', item.brand_name)}
                            />
                            <SearchGroup
                                title={t('search.articles')} icon={<BookOpen size={16} />}
                                items={results.articles} labelKey="article_name"
                                onSelect={(item) => handleSelect('/app-data', item.article_name)}
                            />
                        </>
                    ) : (
                        <div className="no-results">{t('search.noResults')}</div>
                    )}
                </div>
            )}
        </div>
    );
}

function SearchGroup({ title, icon, items, labelKey, onSelect }) {
    if (items.length === 0) return null;
    return (
        <div className="search-group">
            <div className="group-header">{icon} {title}</div>
            {items.map((item, idx) => (
                <div
                    key={item.cosmetic_id || item.user_id || item.brand_id || item.article_id || idx}
                    className="search-item"
                    onClick={() => onSelect(item)}
                >
                    <span>{item[labelKey]}</span>
                    <ArrowRight size={14} className="arrow" />
                </div>
            ))}
        </div>
    );
}
