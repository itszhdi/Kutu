import React, { useMemo } from 'react';
import DatePicker, { registerLocale } from 'react-datepicker';
import { useTranslation } from 'react-i18next';
import { ru, enGB, kk } from 'date-fns/locale';
import 'react-datepicker/dist/react-datepicker.css';
import './LocalizedDatePicker.css';

registerLocale('ru', ru);
registerLocale('en', enGB);
registerLocale('kk', kk);

export default function LocalizedDatePicker({ value, onChange, placeholder, className }) {
    const { i18n } = useTranslation();
    const lang = i18n.language?.split('-')[0] || 'ru';
    const parsedDate = useMemo(() => {
        if (!value) return null;
        
        if (typeof value === 'string') {
            const [year, month, day] = value.split('T')[0].split('-');
            return new Date(year, month - 1, day);
        }
        
        return new Date(value);
    }, [value]);

    const handleChange = (date) => {
        if (!date) {
            onChange('');
            return;
        }

        const year = date.getFullYear();
        const month = String(date.getMonth() + 1).padStart(2, '0');
        const day = String(date.getDate()).padStart(2, '0');
        
        onChange(`${year}-${month}-${day}`);
    };

    return (
        <DatePicker
            locale={lang}
            selected={parsedDate}
            onChange={handleChange}
            dateFormat="dd.MM.yyyy"
            placeholderText={placeholder}
            className={className}
            calendarClassName="glass-calendar"
            autoComplete="off"
            showPopperArrow={false}
        />
    );
}