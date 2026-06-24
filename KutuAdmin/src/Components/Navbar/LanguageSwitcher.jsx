import React from 'react';
import { useTranslation } from 'react-i18next';

const LANGUAGES = [
    { code: 'ru', label: 'RU' },
    { code: 'en', label: 'EN' },
    { code: 'kk', label: 'KK' },
];

export default function LanguageSwitcher() {
    const { i18n } = useTranslation();
    const current = i18n.language;

    return (
        <div className="lang-switcher">
            {LANGUAGES.map(({ code, label }) => (
                <button
                    key={code}
                    className={`lang-btn${current === code ? ' lang-btn--active' : ''}`}
                    onClick={() => i18n.changeLanguage(code)}
                >
                    {label}
                </button>
            ))}
        </div>
    );
}
