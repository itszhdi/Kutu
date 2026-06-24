import React, { useState, useEffect } from 'react';
import { useTranslation } from 'react-i18next';
import { profileService } from '../../api/profileService';
import { Hash, User as UserIcon, Mail, Lock, Pencil, X, Check, AlertCircle } from 'lucide-react';
import bigLogo from '../../assets/bigLogo.png';
import './Profile.css';

const PASSWORD_REGEX = /^(?=.*[A-Z])(?=.*\d)(?=.*[!@#$%^&*()\-_=+[\]{};':"\\|,.<>/?`~]).{8,}$/;

const EyeIcon = () => (
    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
        <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
        <circle cx="12" cy="12" r="3"/>
    </svg>
);

const EyeOffIcon = () => (
    <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
        <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94"/>
        <path d="M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19"/>
        <line x1="1" y1="1" x2="23" y2="23"/>
    </svg>
);

export default function Profile() {
    const [user, setUser] = useState(null);
    const { t } = useTranslation();

    const [nameEditing, setNameEditing] = useState(false);
    const [nameInput, setNameInput] = useState('');
    const [nameLoading, setNameLoading] = useState(false);
    const [nameError, setNameError] = useState('');

    const [pwEditing, setPwEditing] = useState(false);
    const [oldPw, setOldPw] = useState('');
    const [newPw, setNewPw] = useState('');
    const [confirmPw, setConfirmPw] = useState('');
    const [showOldPw, setShowOldPw] = useState(false);
    const [showNewPw, setShowNewPw] = useState(false);
    const [showConfirmPw, setShowConfirmPw] = useState(false);
    const [pwLoading, setPwLoading] = useState(false);
    const [pwError, setPwError] = useState('');
    const [pwSuccess, setPwSuccess] = useState('');

    // emailStep: null | 'input' | 'otp'
    const [emailStep, setEmailStep] = useState(null);
    const [emailInput, setEmailInput] = useState('');
    const [otpInput, setOtpInput] = useState('');
    const [emailLoading, setEmailLoading] = useState(false);
    const [emailError, setEmailError] = useState('');

    useEffect(() => {
        profileService.getMe().then(data => {
            setUser(data);
            if (data.pending_email) setEmailStep('otp');
        }).catch(console.error);
    }, []);

    const reload = () => profileService.getMe().then(setUser).catch(console.error);

    const startNameEdit = () => {
        setNameInput(user.name);
        setNameError('');
        setNameEditing(true);
    };

    const cancelNameEdit = () => {
        setNameEditing(false);
        setNameError('');
    };

    const saveName = async () => {
        if (!nameInput.trim() || nameInput.trim().length < 2) {
            setNameError(t('profile.nameMinLength'));
            return;
        }
        setNameLoading(true);
        setNameError('');
        try {
            await profileService.updateName(nameInput.trim());
            await reload();
            setNameEditing(false);
        } catch (err) {
            setNameError(err?.response?.data?.detail || t('profile.saveError'));
        } finally {
            setNameLoading(false);
        }
    };

    const submitEmailChange = async () => {
        if (!emailInput.trim()) return;
        setEmailLoading(true);
        setEmailError('');
        try {
            await profileService.updateEmail(emailInput.trim());
            await reload();
            setEmailStep('otp');
        } catch (err) {
            setEmailError(err?.response?.data?.detail || t('profile.saveError'));
        } finally {
            setEmailLoading(false);
        }
    };

    const submitOtp = async () => {
        if (!otpInput.trim()) return;
        setEmailLoading(true);
        setEmailError('');
        try {
            await profileService.verifyEmail(otpInput.trim());
            await reload();
            setEmailStep(null);
            setEmailInput('');
            setOtpInput('');
        } catch (err) {
            setEmailError(err?.response?.data?.detail || t('profile.invalidCode'));
        } finally {
            setEmailLoading(false);
        }
    };

    const cancelEmailChange = () => {
        setEmailStep(null);
        setEmailInput('');
        setOtpInput('');
        setEmailError('');
    };

    const startPwEdit = () => {
        setOldPw('');
        setNewPw('');
        setConfirmPw('');
        setPwError('');
        setPwSuccess('');
        setPwEditing(true);
    };

    const cancelPwEdit = () => {
        setPwEditing(false);
        setPwError('');
        setPwSuccess('');
    };

    const savePassword = async () => {
        setPwError('');
        setPwSuccess('');
        if (!PASSWORD_REGEX.test(newPw)) {
            setPwError(t('validation.passwordTooWeak'));
            return;
        }
        if (newPw !== confirmPw) {
            setPwError(t('profile.passwordMismatch'));
            return;
        }
        setPwLoading(true);
        try {
            await profileService.changePassword(oldPw, newPw, confirmPw);
            setPwSuccess(t('profile.passwordChanged'));
            setPwEditing(false);
            setTimeout(() => setPwSuccess(''), 3000);
        } catch (err) {
            setPwError(err?.response?.data?.detail || t('profile.saveError'));
        } finally {
            setPwLoading(false);
        }
    };

    if (!user) return null;

    return (
        <div className="profile">
            <div className="profile-hero">
                <img src={bigLogo} className="profile-logo" alt="KutuAdmin" />
                <div className="profile-hero-info">
                    <h2 className="profile-name">{user.name}</h2>
                    <span className="account-badge">{t('profile.adminBadge')}</span>
                </div>
            </div>

            <div className="profile-info-grid">
                {/* ID card — read-only */}
                <div className="profile-info-card">
                    <Hash size={18} className="info-card-icon" />
                    <span className="info-card-label">{t('profile.labelId')}</span>
                    <span className="info-card-value">{user.admin_id}</span>
                </div>

                {/* Name card */}
                <div className="profile-info-card">
                    <div className="info-card-header">
                        <UserIcon size={18} className="info-card-icon" />
                        {!nameEditing && (
                            <button className="info-card-edit-btn" onClick={startNameEdit} title={t('common.edit')}>
                                <Pencil size={14} />
                            </button>
                        )}
                    </div>
                    <span className="info-card-label">{t('profile.labelName')}</span>
                    {nameEditing ? (
                        <div className="info-card-edit">
                            <input
                                className="profile-edit-input"
                                value={nameInput}
                                onChange={e => setNameInput(e.target.value)}
                                onKeyDown={e => e.key === 'Enter' && saveName()}
                                autoFocus
                            />
                            {nameError && (
                                <span className="profile-field-error"><AlertCircle size={13} /> {nameError}</span>
                            )}
                            <div className="info-card-actions">
                                <button className="profile-action-btn save" onClick={saveName} disabled={nameLoading}>
                                    <Check size={14} /> {t('common.save')}
                                </button>
                                <button className="profile-action-btn cancel" onClick={cancelNameEdit} disabled={nameLoading}>
                                    <X size={14} /> {t('common.cancel')}
                                </button>
                            </div>
                        </div>
                    ) : (
                        <span className="info-card-value">{user.name}</span>
                    )}
                </div>

                {/* Email card */}
                <div className="profile-info-card">
                    <div className="info-card-header">
                        <Mail size={18} className="info-card-icon" />
                        {!emailStep && (
                            <button className="info-card-edit-btn" onClick={() => { setEmailStep('input'); setEmailError(''); }} title={t('profile.changeEmail')}>
                                <Pencil size={14} />
                            </button>
                        )}
                    </div>
                    <span className="info-card-label">{t('profile.labelEmail')}</span>

                    {!emailStep && (
                        <span className="info-card-value">{user.email || '—'}</span>
                    )}

                    {emailStep === 'input' && (
                        <div className="info-card-edit">
                            <span className="info-card-value" style={{ opacity: 0.5 }}>{user.email}</span>
                            <input
                                className="profile-edit-input"
                                type="email"
                                placeholder={t('profile.newEmailPlaceholder')}
                                value={emailInput}
                                onChange={e => setEmailInput(e.target.value)}
                                onKeyDown={e => e.key === 'Enter' && submitEmailChange()}
                                autoFocus
                            />
                            {emailError && (
                                <span className="profile-field-error"><AlertCircle size={13} /> {emailError}</span>
                            )}
                            <div className="info-card-actions">
                                <button className="profile-action-btn save" onClick={submitEmailChange} disabled={emailLoading || !emailInput.trim()}>
                                    <Check size={14} /> {t('profile.sendCode')}
                                </button>
                                <button className="profile-action-btn cancel" onClick={cancelEmailChange} disabled={emailLoading}>
                                    <X size={14} /> {t('common.cancel')}
                                </button>
                            </div>
                        </div>
                    )}

                    {emailStep === 'otp' && (
                        <div className="info-card-edit">
                            {user.pending_email && (
                                <span className="profile-pending-email">{t('profile.pendingEmail')}: <strong>{user.pending_email}</strong></span>
                            )}
                            <p className="profile-otp-hint">{t('profile.otpHint')}</p>
                            <input
                                className="profile-edit-input profile-otp-input"
                                type="text"
                                maxLength={6}
                                placeholder="000000"
                                value={otpInput}
                                onChange={e => setOtpInput(e.target.value.replace(/\D/g, ''))}
                                onKeyDown={e => e.key === 'Enter' && submitOtp()}
                                autoFocus
                            />
                            {emailError && (
                                <span className="profile-field-error"><AlertCircle size={13} /> {emailError}</span>
                            )}
                            <div className="info-card-actions">
                                <button className="profile-action-btn save" onClick={submitOtp} disabled={emailLoading || otpInput.length < 6}>
                                    <Check size={14} /> {t('profile.verify')}
                                </button>
                                <button className="profile-action-btn cancel" onClick={cancelEmailChange} disabled={emailLoading}>
                                    <X size={14} /> {t('common.cancel')}
                                </button>
                            </div>
                        </div>
                    )}
                </div>

                {/* Password card */}
                <div className="profile-info-card profile-pw-card">
                    <div className="info-card-header">
                        <Lock size={18} className="info-card-icon" />
                        {!pwEditing && (
                            <button className="info-card-edit-btn" onClick={startPwEdit} title={t('profile.changePassword')}>
                                <Pencil size={14} />
                            </button>
                        )}
                    </div>
                    <span className="info-card-label">{t('profile.labelPassword')}</span>

                    {!pwEditing ? (
                        <span className="info-card-value">••••••••</span>
                    ) : (
                        <div className="info-card-edit">
                            <div className="pw-fields">
                                <div className="profile-pw-field">
                                    <input
                                        className="profile-edit-input"
                                        type={showOldPw ? 'text' : 'password'}
                                        placeholder={t('profile.oldPasswordPlaceholder')}
                                        value={oldPw}
                                        onChange={e => setOldPw(e.target.value)}
                                        autoFocus
                                    />
                                    <button type="button" className="profile-pw-toggle" onClick={() => setShowOldPw(v => !v)}>
                                        {showOldPw ? <EyeOffIcon /> : <EyeIcon />}
                                    </button>
                                </div>
                                <div className="profile-pw-field">
                                    <input
                                        className="profile-edit-input"
                                        type={showNewPw ? 'text' : 'password'}
                                        placeholder={t('profile.newPasswordPlaceholder')}
                                        value={newPw}
                                        onChange={e => setNewPw(e.target.value)}
                                    />
                                    <button type="button" className="profile-pw-toggle" onClick={() => setShowNewPw(v => !v)}>
                                        {showNewPw ? <EyeOffIcon /> : <EyeIcon />}
                                    </button>
                                </div>
                                <div className="profile-pw-field">
                                    <input
                                        className="profile-edit-input"
                                        type={showConfirmPw ? 'text' : 'password'}
                                        placeholder={t('profile.confirmPasswordPlaceholder')}
                                        value={confirmPw}
                                        onChange={e => setConfirmPw(e.target.value)}
                                        onKeyDown={e => e.key === 'Enter' && savePassword()}
                                    />
                                    <button type="button" className="profile-pw-toggle" onClick={() => setShowConfirmPw(v => !v)}>
                                        {showConfirmPw ? <EyeOffIcon /> : <EyeIcon />}
                                    </button>
                                </div>
                            </div>
                            {pwError && (
                                <span className="profile-field-error"><AlertCircle size={13} /> {pwError}</span>
                            )}
                            {pwSuccess && (
                                <span className="profile-pw-success"><Check size={13} /> {pwSuccess}</span>
                            )}
                            <div className="info-card-actions">
                                <button className="profile-action-btn save" onClick={savePassword} disabled={pwLoading || !oldPw || !newPw || !confirmPw}>
                                    <Check size={14} /> {t('common.save')}
                                </button>
                                <button className="profile-action-btn cancel" onClick={cancelPwEdit} disabled={pwLoading}>
                                    <X size={14} /> {t('common.cancel')}
                                </button>
                            </div>
                        </div>
                    )}
                </div>
            </div>
        </div>
    );
}
