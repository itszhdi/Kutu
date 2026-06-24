// Single source of truth for chart colors. Use these — do not hardcode hex values inside chart JSX.

// ── Tonal palettes: [vivid → soft pastel], one per accent color ────
// Each chart should use exactly ONE palette — the first entry is the
// dominant accent, the rest are progressively lighter tones.
export const PALETTES = {
    blue:   ['#4D85C0', '#7AA5D4', '#A3C2E3', '#C4D9EE', '#E2EDF7'],
    purple: ['#B689D8', '#C9A4E2', '#D9BEEC', '#E8D5F4', '#F3EAF9'],
    red:    ['#F18F8E', '#F5ADAC', '#F8C4C3', '#FAD9D9', '#FDEEED'],
    amber:  ['#FFB74D', '#FFC672', '#FFD596', '#FFE3BB', '#FFEFD8'],
};

// ── Legacy exports (kept for components outside Dashboard) ──────────
export const SERIES_COLORS = [
    '#F18F8E', '#4D85C0', '#B689D8', '#FFB74D',
    '#F5ADAC', '#7AA5D4', '#C9A4E2', '#FFC672',
];

export const SEMANTIC_COLORS = {
    success: '#B689D8',
    warning: '#FFB74D',
    danger:  '#F18F8E',
    info:    '#4D85C0',
    neutral: '#9ca3af',
};

export function colorForSegment(label, index = 0) {
    if (!label) return SERIES_COLORS[index % SERIES_COLORS.length];
    let hash = 0;
    for (let i = 0; i < label.length; i++) hash = (hash << 5) - hash + label.charCodeAt(i);
    return SERIES_COLORS[Math.abs(hash) % SERIES_COLORS.length];
}

export function colorForDelta(deltaPct) {
    if (deltaPct > 0.5) return SEMANTIC_COLORS.success;
    if (deltaPct < -0.5) return SEMANTIC_COLORS.danger;
    return SEMANTIC_COLORS.neutral;
}

// Heatmap: transparent (no activity) → vivid blue-purple (high activity)
export function heatmapColor(intensity) {
    const clamped = Math.max(0, Math.min(1, intensity));
    if (clamped < 0.01) return 'transparent';
    // Interpolate blue #4D85C0 → purple #B689D8
    const r = Math.round(77  + (182 - 77)  * clamped);
    const g = Math.round(133 + (137 - 133) * clamped);
    const b = Math.round(192 + (216 - 192) * clamped);
    const alpha = 0.25 + 0.75 * clamped;
    return `rgba(${r}, ${g}, ${b}, ${alpha})`;
}
