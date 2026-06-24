import React, { useState, useEffect } from 'react';
import { useNavigate, Link } from 'react-router-dom';
import { useTranslation } from 'react-i18next';
import { authService, isAuthenticated } from '../../api/authService';
import './Login.css';

const EMAIL_REGEX = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
const PASSWORD_REGEX = /^(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*()\-_=+[\]{};':"\\|,.<>/?`~]).{8,}$/;

export default function Login() {
    const [email, setEmail] = useState('');
    const [password, setPassword] = useState('');
    const [showPassword, setShowPassword] = useState(false);
    const [error, setError] = useState('');
    const navigate = useNavigate();
    const { t } = useTranslation();

    useEffect(() => {
        if (isAuthenticated()) {
            navigate('/');
        }
    }, [navigate]);

    const handleLogin = async (e) => {
        e.preventDefault();
        setError('');

        if (!EMAIL_REGEX.test(email)) {
            setError(t('validation.emailInvalid'));
            return;
        }
        if (!PASSWORD_REGEX.test(password)) {
            setError(t('validation.passwordTooWeak'));
            return;
        }

        try {
            await authService.login(email, password);
            navigate('/');
        } catch (err) {
            if (err.response) {
                const status = err.response.status;
                if (status === 401) setError(t('login.error.wrongCredentials'));
                else if (status === 403) setError(t('login.error.noAdmin'));
                else if (status >= 500) setError(t('login.error.server500'));
                else setError(t('login.error.serverCode', { code: status }));
            } else if (err.request) {
                setError(t('login.error.noResponse'));
            } else {
                setError(t('login.error.unknown'));
            }
        }
    };

    return (
        <div className="login-container">
            <form className="login-form" onSubmit={handleLogin}>
                <h1 className="login-form-title">{t('login.title')}</h1>
                <p className="login-form-subtitle">{t('login.subtitle')}</p>

                {error && <p className="error-message">{error}</p>}

                <div className="input-group">
                    <label>{t('login.emailLabel')}</label>
                    <input
                        type="email"
                        value={email}
                        onChange={(e) => setEmail(e.target.value)}
                        placeholder={t('login.emailPlaceholder')}
                        required
                    />
                </div>

                <div className="input-group">
                    <label>{t('login.passwordLabel')}</label>
                    <div className="password-wrapper">
                        <input
                            type={showPassword ? 'text' : 'password'}
                            value={password}
                            onChange={(e) => setPassword(e.target.value)}
                            placeholder={t('login.passwordPlaceholder')}
                            required
                        />
                        <button
                            type="button"
                            className="password-toggle"
                            onClick={() => setShowPassword(v => !v)}
                            aria-label={showPassword ? t('login.hidePassword') : t('login.showPassword')}
                        >
                            {showPassword ? (
                                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
                                    <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94"/>
                                    <path d="M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19"/>
                                    <line x1="1" y1="1" x2="23" y2="23"/>
                                </svg>
                            ) : (
                                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
                                    <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                                    <circle cx="12" cy="12" r="3"/>
                                </svg>
                            )}
                        </button>
                    </div>
                </div>

                <button type="submit" className="login-button">{t('login.submit')}</button>

                <p className="login-nav-link">
                    {t('login.noAccount')} <Link to="/register">{t('login.register')}</Link>
                </p>
            </form>
        </div>
    );
}
