import React from 'react';
import {
    BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer, Cell
} from 'recharts';
import { useTranslation } from 'react-i18next';
import { useChartColors } from '../../hooks/useChartColors';

const BarChartWidget = ({ data = [], colors = [], title }) => {
    const c = useChartColors();
    const { t } = useTranslation();

    if (!data.length) return <div className="widget">{t('common.noData')}</div>;

    const CustomTooltip = ({ active, payload, label }) => {
        if (active && payload && payload.length) {
            return (
                <div style={{ ...c.tooltipStyle, padding: '8px 14px' }}>
                    <p style={{ color: c.tooltipLabelColor, marginBottom: 4, fontSize: 12 }}>{label}</p>
                    <strong style={{ color: c.tooltipStyle.color }}>{payload[0].value}</strong>
                </div>
            );
        }
        return null;
    };

    return (
        <div className="widget">
            <h3>{title}</h3>
            <ResponsiveContainer width="100%" height={250}>
                <BarChart data={data} margin={{ top: 10, right: 20, left: 0, bottom: 0 }}>
                    <CartesianGrid strokeDasharray="3 3" vertical={false} stroke={c.gridColor} />
                    <XAxis
                        dataKey="name"
                        tick={{ fill: c.axisTickColor, fontSize: 12 }}
                        axisLine={{ stroke: c.axisLineColor }}
                        tickLine={false}
                    />
                    <YAxis
                        tick={{ fill: c.axisTickColor, fontSize: 12 }}
                        axisLine={false}
                        tickLine={false}
                    />
                    <Tooltip content={<CustomTooltip />} cursor={{ fill: c.cursorFill }} />
                    <Bar dataKey="value" radius={[4, 4, 0, 0]}>
                        {data.map((_, index) => (
                            <Cell key={`cell-${index}`} fill={colors[index % colors.length] || '#4D85C0'} />
                        ))}
                    </Bar>
                </BarChart>
            </ResponsiveContainer>
        </div>
    );
};

export default BarChartWidget;
