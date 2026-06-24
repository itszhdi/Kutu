import React, { createContext, useState, useContext, useEffect } from 'react';

const ThemeContext = createContext();

export const ThemeProvider = ({ children }) => {
    const [theme, setTheme] = useState(() => {
        return localStorage.getItem('kutu-theme') || 'light';
    });

    useEffect(() => {
        const root = document.documentElement;
        if (theme === 'dark') {
            root.setAttribute('data-theme', 'dark');
        } else {
            root.removeAttribute('data-theme');
        }
        localStorage.setItem('kutu-theme', theme);
    }, [theme]);

    const toggleTheme = () => {
        const root = document.documentElement;
        root.classList.add('theme-animating');
        setTheme(prev => (prev === 'dark' ? 'light' : 'dark'));
        setTimeout(() => root.classList.remove('theme-animating'), 600);
    };

    return (
        <ThemeContext.Provider value={{ theme, toggleTheme }}>
            {children}
        </ThemeContext.Provider>
    );
};

export const useTheme = () => useContext(ThemeContext);
