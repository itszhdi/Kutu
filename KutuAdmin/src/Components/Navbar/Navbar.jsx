import React from 'react';
import { useNavigate } from 'react-router-dom';
import { Sun, Moon } from 'lucide-react';
import { useTranslation } from 'react-i18next';
import { useTheme } from '../../Context/ThemeContext';
import GlobalSearch from '../GlobalSearch/GlobalSearch';
import LanguageSwitcher from './LanguageSwitcher';
import './Navbar.css';

export default function Navbar() {
    const navigate = useNavigate();
    const { theme, toggleTheme } = useTheme();
    const { t } = useTranslation();

    return (
        <div className="MainNavbarContainer">
            <div className="navLeft">
                <h1 className="dashText" onClick={() => navigate('/')}>{t('nav.home')}</h1>
            </div>

            <div className="navCenter">
                <GlobalSearch />
            </div>

            <div className="navRight">
                <LanguageSwitcher />
                <button
                    className="theme-toggle-btn"
                    onClick={toggleTheme}
                    title={theme === 'dark' ? t('nav.themeLight') : t('nav.themeDark')}
                >
                    {theme === 'dark' ? <Sun size={18} /> : <Moon size={18} />}
                </button>
            </div>
        </div>
    );
}
