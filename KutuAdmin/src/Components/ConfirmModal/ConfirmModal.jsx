import React, { createContext, useContext, useCallback, useState } from 'react';
import { useTranslation } from 'react-i18next';
import './ConfirmModal.css';

const ConfirmContext = createContext(null);

export function ConfirmProvider({ children }) {
    const [state, setState] = useState(null);

    const confirm = useCallback((message) =>
        new Promise((resolve) => setState({ message, resolve }))
    , []);

    const handle = (result) => {
        state.resolve(result);
        setState(null);
    };

    return (
        <ConfirmContext.Provider value={confirm}>
            {children}
            {state && <ConfirmDialog message={state.message} onConfirm={() => handle(true)} onCancel={() => handle(false)} />}
        </ConfirmContext.Provider>
    );
}

export const useConfirm = () => useContext(ConfirmContext);

function ConfirmDialog({ message, onConfirm, onCancel }) {
    const { t } = useTranslation();
    return (
        <div className="confirm-overlay" onClick={onCancel}>
            <div className="confirm-dialog" onClick={e => e.stopPropagation()}>
                <p className="confirm-message">{message}</p>
                <div className="confirm-actions">
                    <button className="confirm-btn-delete" onClick={onConfirm}>
                        {t('common.confirm.yes')}
                    </button>
                    <button className="cancel-btn" onClick={onCancel}>
                        {t('common.cancel')}
                    </button>
                </div>
            </div>
        </div>
    );
}
