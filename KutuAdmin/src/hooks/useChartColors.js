import { useTheme } from '../Context/ThemeContext';

export function useChartColors() {
    const { theme } = useTheme();
    const isDark = theme === 'dark';

    return {
        gridColor:         isDark ? 'rgba(255,255,255,0.06)' : '#ebebeb',
        axisTickColor:     isDark ? 'rgba(255,255,255,0.40)' : '#9ca3af',
        axisLineColor:     isDark ? 'rgba(255,255,255,0.08)' : '#e5e7eb',
        cursorFill:        isDark ? 'rgba(255,255,255,0.04)' : 'rgba(0,0,0,0.03)',
        polarGridColor:    isDark ? 'rgba(255,255,255,0.08)' : '#e5e7eb',
        polarAxisColor:    isDark ? 'rgba(255,255,255,0.45)' : '#9ca3af',
        radialBarBg:       isDark ? 'rgba(255,255,255,0.04)' : 'rgba(0,0,0,0.05)',
        legendColor:       isDark ? 'rgba(255,255,255,0.50)' : '#6b7280',
        emptyTextColor:    isDark ? 'rgba(255,255,255,0.30)' : '#9ca3af',
        tooltipStyle: {
            background:    isDark ? 'rgba(15,21,32,0.95)' : '#ffffff',
            border:        isDark ? '1px solid rgba(255,255,255,0.12)' : '1px solid #e5e7eb',
            borderRadius:  8,
            color:         isDark ? '#ffffff' : '#111827',
            fontSize:      13,
            backdropFilter: isDark ? 'blur(20px)' : 'none',
            boxShadow:     isDark ? 'none' : '0 4px 16px rgba(0,0,0,0.10)',
        },
        tooltipLabelColor: isDark ? 'rgba(255,255,255,0.5)' : '#6b7280',
    };
}
