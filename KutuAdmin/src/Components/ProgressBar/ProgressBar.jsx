import React from 'react';
import './ProgressBar.css';

export default function ProgressBar({ progress = 0, status = 'running' }) {
    const pct = Math.min(100, Math.max(0, progress));
    return (
        <div className="progress-bar-wrap">
            <div
                className={`progress-bar-fill ${status}`}
                style={{ width: `${pct}%` }}
            />
            <span className="progress-bar-label">{pct}%</span>
        </div>
    );
}
