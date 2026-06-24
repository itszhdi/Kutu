import React, { useState, useEffect } from 'react';
import { useNavigate, Link } from 'react-router-dom';
import { useTranslation } from 'react-i18next';
import { authService, isAuthenticated } from '../../api/authService';
import './Login.css';

const EMAIL_REGEX = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
const PASSWORD_REGEX = /^(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*()\-_=+[\]{};':"\\|,.<>/?`~]).{8,}$/;

const EyeIcon = () => (
    <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
        <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
        <circle cx="12" cy="12" r="3"/>
    </svg>
);

const EyeOffIcon = () => (
    <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
        <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94"/>
        <path d="M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19"/>
        <line x1="1" y1="1" x2="23" y2="23"/>
    </svg>
);

export default function Register() {
    const [name, setName] = useState('');
    const [email, setEmail] = useState('');
    const [password, setPassword] = useState('');
    const [confirmPassword, setConfirmPassword] = useState('');
    const [showPassword, setShowPassword] = useState(false);
    const [showConfirmPassword, setShowConfirmPassword] = useState(false);
    const [error, setError] = useState('');
    const [success, setSuccess] = useState('');
    const navigate = useNavigate();
    const { t } = useTranslation();

    useEffect(() => {
        if (isAuthenticated()) {
            navigate('/users');
        }
    }, [navigate]);

    const handleRegister = async (e) => {
        e.preventDefault();
        setError('');
        setSuccess('');

        if (!EMAIL_REGEX.test(email)) {
            setError(t('validation.emailInvalid'));
            return;
        }
        if (!PASSWORD_REGEX.test(password)) {
            setError(t('validation.passwordTooWeak'));
            return;
        }
        if (password !== confirmPassword) {
            setError(t('register.error.passwordMismatch'));
            return;
        }

        try {
            await authService.register(name, email, password);
            setSuccess(t('register.success'));
            setTimeout(() => navigate('/login'), 1500);
        } catch (err) {
            if (err.response) {
                const status = err.response.status;
                if (status === 409) setError(t('register.error.conflict'));
                else if (status >= 500) setError(t('register.error.server500'));
                else setError(t('register.error.serverCode', { code: status }));
            } else if (err.request) {
                setError(t('register.error.noResponse'));
            } else {
                setError(t('register.error.unknown'));
            }
        }
    };

    return (
        <div className="login-container">
            <form className="login-form" onSubmit={handleRegister}>
                <h1 className="login-form-title">{t('register.title')}</h1>
                <p className="login-form-subtitle">{t('register.subtitle')}</p>

                {error && <p className="error-message">{error}</p>}
                {success && (
                    <p className="error-message" style={{ color: 'var(--accent-green)', background: 'rgba(107,203,119,0.10)', borderColor: 'rgba(107,203,119,0.25)' }}>
                        {success}
                    </p>
                )}

                <div className="input-group">
                    <label>{t('register.nameLabel')}</label>
                    <input
                        type="text"
                        value={name}
                        onChange={(e) => setName(e.target.value)}
                        placeholder={t('register.namePlaceholder')}
                        required
                    />
                </div>

                <div className="input-group">
                    <label>{t('register.emailLabel')}</label>
                    <input
                        type="email"
                        value={email}
                        onChange={(e) => setEmail(e.target.value)}
                        placeholder={t('register.emailPlaceholder')}
                        required
                    />
                </div>

                <div className="input-group">
                    <label>{t('register.passwordLabel')}</label>
                    <div className="password-wrapper">
                        <input
                            type={showPassword ? 'text' : 'password'}
                            value={password}
                            onChange={(e) => setPassword(e.target.value)}
                            placeholder={t('register.passwordPlaceholder')}
                            required
                        />
                        <button
                            type="button"
                            className="password-toggle"
                            onClick={() => setShowPassword(v => !v)}
                            aria-label={showPassword ? t('register.hidePassword') : t('register.showPassword')}
                        >
                            {showPassword ? <EyeOffIcon /> : <EyeIcon />}
                        </button>
                    </div>
                </div>

                <div className="input-group">
                    <label>{t('register.confirmPasswordLabel')}</label>
                    <div className="password-wrapper">
                        <input
                            type={showConfirmPassword ? 'text' : 'password'}
                            value={confirmPassword}
                            onChange={(e) => setConfirmPassword(e.target.value)}
                            placeholder={t('register.confirmPasswordPlaceholder')}
                            required
                        />
                        <button
                            type="button"
                            className="password-toggle"
                            onClick={() => setShowConfirmPassword(v => !v)}
                            aria-label={showConfirmPassword ? t('register.hidePassword') : t('register.showPassword')}
                        >
                            {showConfirmPassword ? <EyeOffIcon /> : <EyeIcon />}
                        </button>
                    </div>
                </div>

                <button type="submit" className="login-button">{t('register.submit')}</button>

                <p className="login-nav-link">
                    {t('register.hasAccount')} <Link to="/login">{t('register.login')}</Link>
                </p>
            </form>
        </div>
    );
}
