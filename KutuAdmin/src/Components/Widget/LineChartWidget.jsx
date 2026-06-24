import React from 'react';
import { XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer, Area, AreaChart } from 'recharts';
import { useChartColors } from '../../hooks/useChartColors';

const LineChartWidget = ({ data, title, color = '#4D85C0' }) => {
    const c = useChartColors();

    if (!data.length) return <div className="widget">Нет данных о продажах</div>;

    return (
        <div className="widget line-chart-widget">
            <h3>{title}</h3>
            <ResponsiveContainer width="100%" height={300}>
                <AreaChart data={data} margin={{ top: 10, right: 30, left: 0, bottom: 0 }}>
                    <defs>
                        <linearGradient id="colorSales" x1="0" y1="0" x2="0" y2="1">
                            <stop offset="5%"  stopColor={color} stopOpacity={0.30} />
                            <stop offset="95%" stopColor={color} stopOpacity={0} />
                        </linearGradient>
                    </defs>
                    <CartesianGrid strokeDasharray="3 3" vertical={false} stroke={c.gridColor} />
                    <XAxis
                        dataKey="date"
                        tick={{ fontSize: 12, fill: c.axisTickColor }}
                        tickLine={false}
                        axisLine={{ stroke: c.axisLineColor }}
                        tickFormatter={(str) => new Date(str).toLocaleDateString('ru', { month: 'short', day: 'numeric' })}
                    />
                    <YAxis
                        tick={{ fontSize: 12, fill: c.axisTickColor }}
                        tickLine={false}
                        axisLine={false}
                    />
                    <Tooltip
                        contentStyle={c.tooltipStyle}
                        labelFormatter={(label) => `Дата: ${new Date(label).toLocaleDateString('ru', { day: 'numeric', month: 'long' })}`}
                    />
                    <Area type="monotone" dataKey="value" stroke={color} fillOpacity={1} fill="url(#colorSales)" strokeWidth={2.5} />
                </AreaChart>
            </ResponsiveContainer>
        </div>
    );
};

export default LineChartWidget;
