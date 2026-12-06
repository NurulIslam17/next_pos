import { useCallback, useEffect, useState } from 'react';
import { api } from '../../api';
import { useAuth } from '../../auth';
import { defaultPosSettings } from '../../posSettings';
import { ErrorBanner, Field, FormActions, PageHeader, inputClass, useList } from '../../components/ui';

const weightOptions = [
    { value: 400, label: '400 · Normal' },
    { value: 500, label: '500 · Medium' },
    { value: 600, label: '600 · Semi bold' },
    { value: 700, label: '700 · Bold' },
    { value: 800, label: '800 · Extra bold' },
    { value: 900, label: '900 · Black' },
];

const numberFields = [
    { key: 'invoice_width_mm', label: 'Invoice width (mm)', step: '0.5', hint: 'Paper width, e.g. 58, 76 or 80.' },
    { key: 'font_size', label: 'Font size (px)', step: '0.1', hint: 'Base text size. Headings and totals scale from it.' },
    { key: 'line_height', label: 'Line height', step: '0.05', hint: 'Gap between lines, e.g. 1.15.' },
    { key: 'letter_spacing', label: 'Letter spacing (px)', step: '0.05', hint: 'Space between characters.' },
    { key: 'padding_left_mm', label: 'Left padding (mm)', step: '0.5', hint: 'Space from the left paper edge.' },
    { key: 'padding_right_mm', label: 'Right padding (mm)', step: '0.5', hint: 'Raise this if the right edge is cut off.' },
];

function Preview({ settings }) {
    const base = Number(settings.font_size) || 5.5;
    const row = 'flex justify-between gap-1';

    return (
        <div className="overflow-x-auto rounded-xl bg-slate-100 p-4 ring-1 ring-slate-200">
            <div
                className="mx-auto bg-white text-black shadow"
                style={{
                    zoom: 2.5,
                    width: `${Number(settings.invoice_width_mm) || 76}mm`,
                    padding: `2mm ${Number(settings.padding_right_mm) || 0}mm 2mm ${Number(settings.padding_left_mm) || 0}mm`,
                    fontFamily: 'Arial, Helvetica, sans-serif',
                    fontSize: `${base}px`,
                    fontWeight: Number(settings.font_weight),
                    lineHeight: Number(settings.line_height),
                    letterSpacing: `${Number(settings.letter_spacing) || 0}px`,
                }}
            >
                <div className="text-center font-extrabold" style={{ fontSize: `${base + 1.5}px` }}>Sample Shop</div>
                <div className="text-center">Sales Invoice</div>
                <div className="my-0.5 border-t border-black" />
                <div>Invoice: SAL-0001</div>
                <div>Date: 2026-12-02</div>
                <div className="my-0.5 border-t border-black" />
                <div className={`${row} font-extrabold`}><span>Item</span><span>Qty X Price</span><span>Disc</span><span>Total</span></div>
                <div className={row}><span>Sample product</span><span>2 X 120.00</span><span>0%</span><span>240.00 Tk</span></div>
                <div className="my-0.5 border-t border-black" />
                <div className={`${row} font-extrabold`} style={{ fontSize: `${base + 1}px` }}><span>Grand Total</span><span>240.00 Tk</span></div>
                <div className={row}><span>Paid</span><span>240.00 Tk</span></div>
                <div className="mt-1 text-center">{settings.footer_text}</div>
            </div>
        </div>
    );
}

export default function PosSetting() {
    const { user, can } = useAuth();
    const canEdit = can('pos_settings.update');
    const isManager = user?.role === 'manager' || Boolean(user?.shop_id);
    const shopsState = useList('/shops');
    const shops = shopsState.items ?? [];
    const [shopId, setShopId] = useState('');
    const [form, setForm] = useState(defaultPosSettings);
    const [original, setOriginal] = useState(defaultPosSettings);
    const [isLoading, setIsLoading] = useState(true);
    const [isSaving, setIsSaving] = useState(false);
    const [errors, setErrors] = useState({});
    const [message, setMessage] = useState('');

    const load = useCallback(async () => {
        try {
            const response = await api('/pos-settings', { params: { shop_id: shopId || undefined } });
            setForm(response.data);
            setOriginal(response.data);
        } catch (error) {
            setMessage(error.message);
        } finally {
            setIsLoading(false);
        }
    }, [shopId]);

    useEffect(() => {
        load();
    }, [load]);

    const set = (key, value) => setForm((current) => ({ ...current, [key]: value }));
    const first = (key) => errors[key]?.[0];
    const fieldClass = `${inputClass} disabled:cursor-not-allowed disabled:bg-slate-50`;

    const handleSubmit = async (event) => {
        event.preventDefault();
        if (!canEdit) return;

        setErrors({});
        setMessage('');
        setIsSaving(true);
        try {
            const response = await api('/pos-settings', { method: 'PUT', body: { ...form, shop_id: shopId || null } });
            setForm(response.data);
            setOriginal(response.data);
            setMessage('POS settings saved.');
        } catch (error) {
            setErrors(error.errors ?? {});
            setMessage(error.message);
        } finally {
            setIsSaving(false);
        }
    };

    if (isLoading) {
        return <div className="rounded-xl bg-white p-8 text-center text-sm text-slate-400 ring-1 ring-slate-200">Loading POS settings…</div>;
    }

    return (
        <div className="mx-auto max-w-5xl space-y-5">
            <PageHeader title="POS Setting" subtitle="Invoice print layout for each shop, used by POS and Sales for the thermal printer." />

            <ErrorBanner message={message} />

            {!isManager && (
                <Field label="Shop">
                    <select value={shopId} onChange={(event) => { setShopId(event.target.value); setErrors({}); setMessage(''); }} className={inputClass}>
                        <option value="">Default (shops without their own layout)</option>
                        {shops.map((shop) => <option key={shop.id} value={shop.id}>{shop.name} ({shop.code})</option>)}
                    </select>
                </Field>
            )}

            <div className="grid gap-5 lg:grid-cols-2">
                <form onSubmit={handleSubmit} className="space-y-4 rounded-xl bg-white p-5 ring-1 ring-slate-200">
                    <div className="grid gap-4 sm:grid-cols-2">
                        {numberFields.map(({ key, label, step, hint }) => (
                            <div key={key}>
                                <Field label={label} error={first(key)}>
                                    <input
                                        type="number"
                                        step={step}
                                        value={form[key] ?? ''}
                                        onChange={(event) => set(key, event.target.value)}
                                        disabled={!canEdit}
                                        className={fieldClass}
                                    />
                                </Field>
                                <p className="mt-1 text-xs text-slate-500">{hint}</p>
                            </div>
                        ))}
                        <Field label="Font weight" error={first('font_weight')}>
                            <select
                                value={form.font_weight}
                                onChange={(event) => set('font_weight', Number(event.target.value))}
                                disabled={!canEdit}
                                className={fieldClass}
                            >
                                {weightOptions.map((option) => (
                                    <option key={option.value} value={option.value}>{option.label}</option>
                                ))}
                            </select>
                        </Field>
                    </div>
                    <Field label="Footer text" error={first('footer_text')}>
                        <input
                            value={form.footer_text ?? ''}
                            onChange={(event) => set('footer_text', event.target.value)}
                            disabled={!canEdit}
                            className={fieldClass}
                        />
                    </Field>
                    {canEdit && <FormActions isSaving={isSaving} onCancel={() => { setForm(original); setErrors({}); }} />}
                </form>

                <div className="space-y-2">
                    <h2 className="text-sm font-semibold text-slate-900">Preview</h2>
                    <Preview settings={form} />
                    <p className="text-xs text-slate-500">Enlarged for reading. Print a real invoice to check the final result on the printer.</p>
                </div>
            </div>
        </div>
    );
}
