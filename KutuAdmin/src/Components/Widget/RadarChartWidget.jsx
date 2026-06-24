import React from 'react';
import {
    Radar, RadarChart, PolarGrid, PolarAngleAxis, PolarRadiusAxis, ResponsiveContainer, Tooltip,
} from 'recharts';
import { useChartColors } from '../../hooks/useChartColors';

const RadarChartWidget = ({ data = [], title, color = '#B689D8' }) => {
    const c = useChartColors();

    if (!data.length) return <div className="widget">Нет данных для радара</div>;

    const CustomTooltip = ({ active, payload }) => {
        if (active && payload && payload.length) {
            return (
                <div style={{ ...c.tooltipStyle, padding: '8px 14px' }}>
                    <span style={{ color: c.tooltipLabelColor }}>{payload[0].name}: </span>
                    <strong style={{ color: c.tooltipStyle.color }}>{payload[0].value}</strong>
                </div>
            );
        }
        return null;
    };

    return (
        <div className="widget">
            <h3>{title}</h3>
            <ResponsiveContainer width="100%" height={300}>
                <RadarChart cx="50%" cy="50%" outerRadius="80%" data={data}>
                    <PolarGrid stroke={c.polarGridColor} />
                    <PolarAngleAxis dataKey="subject" tick={{ fill: c.polarAxisColor, fontSize: 12 }} />
                    <PolarRadiusAxis angle={30} domain={[0, 'auto']} tick={false} axisLine={false} />
                    <Radar name="Количество" dataKey="value" stroke={color} fill={color} fillOpacity={0.30} />
                    <Tooltip content={<CustomTooltip />} />
                </RadarChart>
            </ResponsiveContainer>
        </div>
    );
};

export default RadarChartWidget;
