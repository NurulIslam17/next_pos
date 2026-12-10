/** Quick date-range choices shared by the monitor and report filters. */
export const PERIODS = [
    { value: '', label: 'All time' },
    { value: 'today', label: 'Today' },
    { value: 'week', label: 'This Week' },
    { value: 'month', label: 'This Month' },
    { value: 'last_month', label: 'Last Month' },
    { value: 'custom', label: 'Custom' },
];

export const toIsoDate = (date) => `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}-${String(date.getDate()).padStart(2, '0')}`;

/** Date range for a period, in the browser's local time. The week runs Monday to Sunday. */
export function periodRange(period) {
    const now = new Date();
    const day = new Date(now.getFullYear(), now.getMonth(), now.getDate());

    if (period === 'today') {
        return { from: toIsoDate(day), to: toIsoDate(day) };
    }

    if (period === 'week') {
        const monday = new Date(day);
        monday.setDate(day.getDate() - ((day.getDay() + 6) % 7));
        const sunday = new Date(monday);
        sunday.setDate(monday.getDate() + 6);

        return { from: toIsoDate(monday), to: toIsoDate(sunday) };
    }

    if (period === 'month') {
        return { from: toIsoDate(new Date(day.getFullYear(), day.getMonth(), 1)), to: toIsoDate(new Date(day.getFullYear(), day.getMonth() + 1, 0)) };
    }

    if (period === 'last_month') {
        return { from: toIsoDate(new Date(day.getFullYear(), day.getMonth() - 1, 1)), to: toIsoDate(new Date(day.getFullYear(), day.getMonth(), 0)) };
    }

    return null;
}
