import i18n from 'i18next';
import { initReactI18next } from 'react-i18next';

import ru from './locales/ru.json';
import en from './locales/en.json';
import kk from './locales/kk.json';

i18n
    .use(initReactI18next)
    .init({
        resources: {
            ru: { translation: ru },
            en: { translation: en },
            kk: { translation: kk },
        },
        lng: localStorage.getItem('kutu-lang') || 'ru',
        fallbackLng: 'ru',
        interpolation: { escapeValue: false },
    });

i18n.on('languageChanged', (lng) => localStorage.setItem('kutu-lang', lng));

export default i18n;
