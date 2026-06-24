import React, { useMemo } from 'react';
import { useTranslation } from 'react-i18next';
import { BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, Legend, ResponsiveContainer } from 'recharts';
import { SERIES_COLORS } from './ChartPalette';

const WEEKDAY_KEYS =[
    'weekday.sun', 'weekday.mon', 'weekday.tue', 'weekday.wed', 
    'weekday.thu', 'weekday.fri', 'weekday.sat'
];

export default function HeatmapWidget({ data =[], colors }) {
    const { t } = useTranslation();

    const chartData = useMemo(() => {
        const days = WEEKDAY_KEYS.map((key, index) => ({
            name: t(key),
            morning: 0,
            evening: 0,
        }));

        // Заполняем данные (9 = утро, 21 = вечер)
        for (const cell of data) {
            if (cell.weekday >= 0 && cell.weekday <= 6) {
                if (cell.hour === 9) {
                    days[cell.weekday].morning += cell.count;
                } else if (cell.hour === 21) {
                    days[cell.weekday].evening += cell.count;
                }
            }
        }

        const shiftedToMonday =[...days.slice(1), days[0]];
        return shiftedToMonday;
    }, [data, t]);

    // Безопасные цвета на случай, если colors не передан
    const safeColors = colors || {
        gridColor: 'rgba(150, 150, 150, 0.2)',
        axisTickColor: '#888',
        axisLineColor: 'rgba(150, 150, 150, 0.2)',
        tooltipStyle: { backgroundColor: '#fff', borderRadius: '8px' },
        legendColor: '#888',
        cursorFill: 'rgba(150, 150, 150, 0.1)'
    };

    return (
        <ResponsiveContainer width="100%" height="100%">
            <BarChart data={chartData} margin={{ top: 10, right: 10, left: -20, bottom: 5 }}>
                <CartesianGrid strokeDasharray="3 3" vertical={false} stroke={safeColors.gridColor} />
                <XAxis 
                    dataKey="name" 
                    tick={{ fontSize: 11, fill: safeColors.axisTickColor }} 
                    tickLine={false} 
                    axisLine={{ stroke: safeColors.axisLineColor }} 
                />
                <YAxis 
                    tick={{ fontSize: 11, fill: safeColors.axisTickColor }} 
                    tickLine={false} 
                    axisLine={false} 
                />
                <Tooltip 
                    contentStyle={safeColors.tooltipStyle} 
                    cursor={{ fill: safeColors.cursorFill }}
                />
                <Legend wrapperStyle={{ fontSize: 12, color: safeColors.legendColor }} />
                <Bar 
                    dataKey="morning" 
                    name={t('heatmap.morning', 'Утро')} 
                    fill={SERIES_COLORS[0]} 
                    radius={[3, 3, 0, 0]} 
                />
                <Bar 
                    dataKey="evening" 
                    name={t('heatmap.evening', 'Вечер')} 
                    fill={SERIES_COLORS[1] || "#B689D8"} 
                    radius={[3, 3, 0, 0]} 
                />
            </BarChart>
        </ResponsiveContainer>
    );
}