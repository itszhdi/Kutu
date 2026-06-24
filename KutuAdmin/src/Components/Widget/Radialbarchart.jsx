import React from 'react';
import { RadialBarChart, RadialBar, Tooltip, ResponsiveContainer } from 'recharts';
import { useChartColors } from '../../hooks/useChartColors';

const RadialBarChartWidget = ({ data = [], colors = [], title }) => {
    const c = useChartColors();

    if (!data.length) return <div className="widget">Нет данных</div>;

    const coloredData = data.map((item, i) => ({
        ...item,
        fill: colors[i % colors.length] || '#8884d8',
    }));

    return (
        <div className="widget">
            <h3>{title}</h3>
            <ResponsiveContainer width="100%" height={250}>
                <RadialBarChart
                    cx="50%"
                    cy="50%"
                    innerRadius="20%"
                    outerRadius="90%"
                    barSize={14}
                    data={coloredData}
                    startAngle={90}
                    endAngle={-270}
                >
                    <RadialBar
                        dataKey="value"
                        nameKey="name"
                        background={{ fill: c.radialBarBg }}
                        cornerRadius={6}
                    />
                    <Tooltip
                        contentStyle={c.tooltipStyle}
                        formatter={(value, name) => [value, name]}
                    />
                </RadialBarChart>
            </ResponsiveContainer>

            <ul style={{ listStyle: 'none', padding: 0, margin: '8px 0 0', display: 'flex', flexWrap: 'wrap', gap: '6px 16px' }}>
                {coloredData.map((entry) => (
                    <li key={entry.name} style={{ display: 'flex', alignItems: 'center', gap: 6, fontSize: 12, color: c.legendColor }}>
                        <span style={{ display: 'inline-block', width: 10, height: 10, borderRadius: 2, background: entry.fill, flexShrink: 0 }} />
                        {entry.name}
                        <span style={{ opacity: 0.45 }}>({entry.value})</span>
                    </li>
                ))}
            </ul>
        </div>
    );
};

export default RadialBarChartWidget;
