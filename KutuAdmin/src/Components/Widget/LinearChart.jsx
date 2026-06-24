import React from 'react';
import { XAxis, YAxis, CartesianGrid, Tooltip, Legend, ResponsiveContainer, Area, AreaChart } from 'recharts';
import { useChartColors } from '../../hooks/useChartColors';

const LinearChartWidget = ({ data = [], colors = [], title }) => {
    const c = useChartColors();

    if (!data.length) return <div className="widget">Нет данных</div>;

    const [colorSold, colorFree] = colors;
    const showFree = data.some((d) => d.free != null && d.free > 0);
    const gradId = (key) => `grad-${key}-${title?.replace(/\s+/g, '') ?? 'chart'}`;

    return (
        <div className="widget">
            <h3>{title}</h3>
            <ResponsiveContainer width="100%" height={250}>
                <AreaChart data={data} margin={{ top: 20, right: 30, left: 0, bottom: 0 }}>
                    <defs>
                        <linearGradient id={gradId('sold')} x1="0" y1="0" x2="0" y2="1">
                            <stop offset="5%"  stopColor={colorSold} stopOpacity={0.30} />
                            <stop offset="95%" stopColor={colorSold} stopOpacity={0} />
                        </linearGradient>
                        {showFree && (
                            <linearGradient id={gradId('free')} x1="0" y1="0" x2="0" y2="1">
                                <stop offset="5%"  stopColor={colorFree} stopOpacity={0.25} />
                                <stop offset="95%" stopColor={colorFree} stopOpacity={0} />
                            </linearGradient>
                        )}
                    </defs>
                    <CartesianGrid strokeDasharray="3 3" vertical={false} stroke={c.gridColor} />
                    <XAxis
                        dataKey="month"
                        tick={{ fontSize: 12, fill: c.axisTickColor }}
                        tickLine={false}
                        axisLine={{ stroke: c.axisLineColor }}
                    />
                    <YAxis
                        allowDecimals={false}
                        tickLine={false}
                        axisLine={false}
                        tick={{ fontSize: 12, fill: c.axisTickColor }}
                    />
                    <Tooltip
                        contentStyle={c.tooltipStyle}
                        formatter={(value, name) => [value, name === 'sold' ? 'Продано' : 'Свободно']}
                    />
                    <Legend
                        formatter={(value) => (value === 'sold' ? 'Продано' : 'Свободно')}
                        wrapperStyle={{ color: c.legendColor, fontSize: 12 }}
                    />
                    {showFree && (
                        <Area type="monotone" dataKey="free" name="free" stroke={colorFree} strokeWidth={2} strokeDasharray="4 3" fill={`url(#${gradId('free')})`} />
                    )}
                    <Area type="monotone" dataKey="sold" name="sold" stroke={colorSold} strokeWidth={2.5} fill={`url(#${gradId('sold')})`} dot={false} activeDot={{ r: 5 }} />
                </AreaChart>
            </ResponsiveContainer>
        </div>
    );
};

export default LinearChartWidget;
