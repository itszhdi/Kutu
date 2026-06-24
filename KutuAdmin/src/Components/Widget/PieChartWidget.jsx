import React from 'react';
import { PieChart, Pie, Cell, ResponsiveContainer, Tooltip, Legend } from 'recharts';
import { useTranslation } from 'react-i18next';
import { useChartColors } from '../../hooks/useChartColors';

const PieChartWidget = ({ data = [], colors = [], title }) => {
    const c = useChartColors();
    const { t } = useTranslation();

    if (!data.length) return <div className="widget">{t('common.noData')}</div>;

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

    const renderLegend = (props) => (
        <ul style={{ listStyle: 'none', padding: 0, display: 'flex', justifyContent: 'center', gap: 16, flexWrap: 'wrap', marginTop: 8 }}>
            {props.payload.map((entry, index) => (
                <li key={index} style={{ display: 'flex', alignItems: 'center', gap: 6, fontSize: 12, color: c.legendColor }}>
                    <span style={{ width: 8, height: 8, borderRadius: '50%', background: entry.color, display: 'inline-block' }} />
                    {entry.value}
                </li>
            ))}
        </ul>
    );

    return (
        <div className="widget">
            <h3>{title}</h3>
            <ResponsiveContainer width="100%" height={250}>
                <PieChart>
                    <Pie data={data} innerRadius={60} outerRadius={85} dataKey="value" nameKey="name" strokeWidth={0}>
                        {data.map((_, i) => (
                            <Cell key={i} fill={colors[i % colors.length]} />
                        ))}
                    </Pie>
                    <Tooltip content={<CustomTooltip />} />
                    <Legend content={renderLegend} />
                </PieChart>
            </ResponsiveContainer>
        </div>
    );
};

export default PieChartWidget;
