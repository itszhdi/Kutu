import React, { useMemo } from 'react';
import { BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer, Cell } from 'recharts';
import { useChartColors } from '../../hooks/useChartColors';

const TimelineChartWidget = ({ data = [], title }) => {
    const c = useChartColors();

    const { startTimestamp, endTimestamp, dateRangeLabel } = useMemo(() => {
        const now = new Date();
        const start = new Date(now.getFullYear(), now.getMonth() - 2, 1);
        const end = new Date(now.getFullYear(), now.getMonth() + 1, 0, 23, 59, 59);
        const format = (d) => d.toLocaleString('ru', { month: 'long' });
        return {
            startTimestamp: start.getTime(),
            endTimestamp: end.getTime(),
            dateRangeLabel: `с ${format(start)} по ${format(now)}`
        };
    }, []);

    const filteredData = useMemo(() => {
        return data.filter(item => item.range[0] >= startTimestamp && item.range[0] <= endTimestamp);
    }, [data, startTimestamp, endTimestamp]);

    const formatAxisDate = (tickItem) =>
        new Date(tickItem).toLocaleDateString('ru', { day: 'numeric', month: 'short' });

    const CustomTooltip = ({ active, payload, label }) => {
        if (active && payload && payload.length) {
            const range = payload[0].value;
            if (!Array.isArray(range)) return null;
            const dateStr = new Date(range[0]).toLocaleDateString('ru', { day: 'numeric', month: 'long', year: 'numeric' });
            return (
                <div style={{ ...c.tooltipStyle, padding: '8px 14px', maxWidth: 240 }}>
                    <p style={{ color: c.tooltipLabelColor, marginBottom: 4, fontSize: 12 }}>{label}</p>
                    <strong style={{ color: c.tooltipStyle.color }}>{dateStr}</strong>
                </div>
            );
        }
        return null;
    };

    if (!filteredData.length) {
        return (
            <div className="widget timeline-widget">
                <h3>{title}</h3>
                <div style={{ padding: '20px', textAlign: 'center', color: c.emptyTextColor, fontSize: 13 }}>
                    За последние 3 месяца мероприятий не найдено
                </div>
            </div>
        );
    }

    return (
        <div className="widget timeline-widget">
            <div style={{ marginBottom: 16 }}>
                <h3 style={{ margin: 0 }}>{title}</h3>
                <small style={{ color: c.emptyTextColor, fontSize: 12 }}>{dateRangeLabel}</small>
            </div>

            <ResponsiveContainer width="100%" height={450}>
                <BarChart layout="vertical" data={filteredData} margin={{ top: 5, right: 30, left: 20, bottom: 25 }}>
                    <CartesianGrid strokeDasharray="3 3" horizontal={false} stroke={c.gridColor} />
                    <XAxis
                        type="number"
                        domain={[startTimestamp, endTimestamp]}
                        tickFormatter={formatAxisDate}
                        tick={{ fill: c.axisTickColor, fontSize: 11 }}
                        axisLine={{ stroke: c.axisLineColor }}
                        tickLine={false}
                    />
                    <YAxis
                        dataKey="name"
                        type="category"
                        width={150}
                        tick={{ fill: c.axisTickColor, fontSize: 11 }}
                        axisLine={false}
                        tickLine={false}
                    />
                    <Tooltip content={<CustomTooltip />} cursor={{ fill: c.cursorFill }} />
                    <Bar dataKey="range" radius={[6, 6, 6, 6]} barSize={12}>
                        {filteredData.map((entry, index) => (
                            <Cell key={`cell-${index}`} fill={entry.color || '#4D85C0'} />
                        ))}
                    </Bar>
                </BarChart>
            </ResponsiveContainer>
        </div>
    );
};

export default TimelineChartWidget;
