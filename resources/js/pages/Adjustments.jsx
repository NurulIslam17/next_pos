import { useEffect, useRef, useState } from 'react';
import { FiChevronLeft, FiChevronRight, FiMinus, FiPlus, FiSave, FiSearch, FiX } from 'react-icons/fi';
import { api } from '../api';
import { useAuth } from '../auth';
import { Badge, DateInput, ErrorBanner, Field, inputClass, PageHeader, primaryButton, secondaryButton, Table, useList, useSubmit } from '../components/ui';

const today = () => new Date().toISOString().slice(0, 10);
const filterInput = 'w-full rounded-md border border-slate-300 px-3 py-2 text-sm focus:border-indigo-500 focus:outline-none focus:ring-1 focus:ring-indigo-500';
const REASONS = ['Stock count correction', 'Damaged', 'Expired', 'Lost / stolen', 'Found', 'Opening stock', 'Other'];

const TypeBadge = ({ type }) => (
    <Badge tone={type === 'increase' ? 'green' : 'amber'}>{type === 'increase' ? 'Increment' : 'Decrement'}</Badge>
);

function ProductSearch({ onSelect }) {
    const [term, setTerm] = useState('');
    const [results, setResults] = useState([]);
    const [isOpen, setIsOpen] = useState(false);
    const [isLoading, setIsLoading] = useState(false);
    const boxRef = useRef(null);

    useEffect(() => {
        if (!isOpen) return undefined;

        let active = true;
        const timer = setTimeout(async () => {
            setIsLoading(true);
            try {
                const response = await api('/adjustments/products', { params: { search: term.trim() || undefined } });
                if (active) setResults(response.data ?? []);
            } catch {
                if (active) setResults([]);
            } finally {
                if (active) setIsLoading(false);
            }
        }, 250);

        return () => {
            active = false;
            clearTimeout(timer);
        };
    }, [term, isOpen]);

    useEffect(() => {
        const close = (event) => {
            if (boxRef.current && !boxRef.current.contains(event.target)) setIsOpen(false);
        };
        document.addEventListener('mousedown', close);
        return () => document.removeEventListener('mousedown', close);
    }, []);

    return (
        <div ref={boxRef} className="relative">
            <FiSearch className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-slate-400" />
            <input
                value={term}
                onChange={(event) => { setTerm(event.target.value); setIsOpen(true); }}
                onFocus={() => setIsOpen(true)}
                placeholder="Search product by name or SKU…"
                className={`${inputClass} mt-0 pl-9`}
            />
            {isOpen && (
                <div className="absolute z-20 mt-1 max-h-72 w-full overflow-y-auto rounded-md bg-white shadow-lg ring-1 ring-slate-200">
                    {isLoading && <div className="px-3 py-3 text-sm text-slate-400">Searching…</div>}
                    {!isLoading && results.length === 0 && <div className="px-3 py-3 text-sm text-slate-400">No products found.</div>}
                    {!isLoading && results.map((product) => (
                        <button
                            key={product.id}
                            type="button"
                            onClick={() => { onSelect(product); setTerm(''); setIsOpen(false); }}
                            className="flex w-full items-center justify-between gap-3 px-3 py-2 text-left text-sm hover:bg-slate-50"
                        >
                            <span>
                                <span className="font-medium">{product.name}</span>
                                <span className="block text-xs text-slate-500">{product.sku}{product.created_by_shop ? ` · ${product.created_by_shop}` : ''}</span>
                            </span>
                            <span className="whitespace-nowrap text-xs text-slate-500">Stock {product.stock}</span>
                        </button>
                    ))}
                </div>
            )}
        </div>
    );
}

function AdjustmentForm({ onSaved }) {
    const { message, isSaving, submit, first } = useSubmit();
    const [product, setProduct] = useState(null);
    const [type, setType] = useState('increase');
    const [quantity, setQuantity] = useState('');
    const [date, setDate] = useState(today());
    const [reason, setReason] = useState(REASONS[0]);
    const [note, setNote] = useState('');
    const [done, setDone] = useState('');

    const current = Number(product?.stock ?? 0);
    const reserved = Number(product?.reserved_stock ?? 0);
    const removable = Math.max(current - reserved, 0);
    const amount = Math.max(Math.floor(Number(quantity) || 0), 0);
    const balance = type === 'increase' ? current + amount : current - amount;
    const isTooMany = type === 'decrease' && amount > removable;
    const canSave = product && amount > 0 && !isTooMany;

    const select = (picked) => {
        setProduct(picked);
        setQuantity('');
        setDone('');
    };

    const handleSubmit = async (event) => {
        event.preventDefault();
        if (!canSave) return;

        setDone('');
        const saved = await submit(async () => {
            const response = await api('/adjustments', {
                method: 'POST',
                body: { product_id: product.id, type, quantity: amount, adjustment_date: date, reason, note: note || null },
            });
            setProduct((currentProduct) => ({ ...currentProduct, stock: response.data.stock_after }));
            setDone(`${response.data.adjustment_no}: stock ${response.data.stock_before} → ${response.data.stock_after}`);
        });

        if (saved) {
            setQuantity('');
            setNote('');
            onSaved();
        }
    };

    return (
        <form onSubmit={handleSubmit} className="space-y-4 rounded-xl bg-white p-5 ring-1 ring-slate-200">
            <h2 className="text-sm font-semibold text-slate-900">Adjust stock</h2>
            <ErrorBanner message={message} />
            {done && <div className="rounded-md bg-emerald-50 px-3 py-2 text-sm text-emerald-700">Stock adjusted · {done}</div>}

            <Field label="Product" error={first('product_id')}>
                <ProductSearch onSelect={select} />
            </Field>

            {product && (
                <div className="flex items-start justify-between gap-3 rounded-lg bg-slate-50 p-4 ring-1 ring-slate-200">
                    <div>
                        <div className="font-medium">{product.name}</div>
                        <div className="text-xs text-slate-500">{product.sku}{product.created_by_shop ? ` · ${product.created_by_shop}` : ''}</div>
                        {reserved > 0 && <div className="mt-1 text-xs text-amber-700">{reserved} allocated to other shops · {removable} can be removed</div>}
                    </div>
                    <div className="flex items-start gap-3">
                        <div className="text-right">
                            <div className="text-xs text-slate-500">Present stock</div>
                            <div className="text-2xl font-semibold text-slate-900">{current}</div>
                        </div>
                        <button type="button" onClick={() => setProduct(null)} className="rounded p-1 text-slate-400 hover:bg-slate-200" aria-label="Clear product"><FiX /></button>
                    </div>
                </div>
            )}

            {product && (
                <>
                    <div className="grid gap-4 sm:grid-cols-2">
                        <Field label="Adjustment">
                            <div className="mt-1 grid grid-cols-2 gap-2">
                                <button
                                    type="button"
                                    onClick={() => setType('increase')}
                                    className={`inline-flex items-center justify-center gap-1 rounded-md border px-3 py-2 text-sm font-medium ${type === 'increase' ? 'border-emerald-600 bg-emerald-600 text-white' : 'border-slate-300 bg-white text-slate-700 hover:bg-slate-50'}`}
                                >
                                    <FiPlus className="h-4 w-4" /> Increment
                                </button>
                                <button
                                    type="button"
                                    onClick={() => setType('decrease')}
                                    className={`inline-flex items-center justify-center gap-1 rounded-md border px-3 py-2 text-sm font-medium ${type === 'decrease' ? 'border-amber-600 bg-amber-600 text-white' : 'border-slate-300 bg-white text-slate-700 hover:bg-slate-50'}`}
                                >
                                    <FiMinus className="h-4 w-4" /> Decrement
                                </button>
                            </div>
                        </Field>
                        <Field label="Quantity" error={first('quantity')}>
                            <input type="number" min="1" step="1" value={quantity} onChange={(event) => setQuantity(event.target.value)} className={inputClass} placeholder="0" />
                        </Field>
                        <Field label="Date" error={first('adjustment_date')}>
                            <DateInput value={date} onChange={(event) => setDate(event.target.value)} />
                        </Field>
                        <Field label="Reason" error={first('reason')}>
                            <select value={reason} onChange={(event) => setReason(event.target.value)} className={inputClass}>
                                {REASONS.map((option) => <option key={option} value={option}>{option}</option>)}
                            </select>
                        </Field>
                    </div>
                    <Field label="Note" error={first('note')}>
                        <textarea value={note} onChange={(event) => setNote(event.target.value)} rows={2} className={inputClass} placeholder="Optional" />
                    </Field>

                    <div className={`grid grid-cols-3 items-center gap-2 rounded-lg p-4 text-center ring-1 ${isTooMany ? 'bg-red-50 ring-red-200' : 'bg-indigo-50 ring-indigo-100'}`}>
                        <div>
                            <div className="text-xs text-slate-500">Present stock</div>
                            <div className="text-lg font-semibold">{current}</div>
                        </div>
                        <div>
                            <div className="text-xs text-slate-500">{type === 'increase' ? 'Add' : 'Remove'}</div>
                            <div className={`text-lg font-semibold ${type === 'increase' ? 'text-emerald-700' : 'text-amber-700'}`}>{type === 'increase' ? '+' : '−'}{amount}</div>
                        </div>
                        <div>
                            <div className="text-xs text-slate-500">New balance</div>
                            <div className={`text-lg font-semibold ${isTooMany ? 'text-red-700' : 'text-indigo-700'}`}>{isTooMany ? '—' : balance}</div>
                        </div>
                    </div>
                    {isTooMany && <p className="text-sm text-red-600">Only {removable} can be removed from this product.</p>}

                    <div className="flex justify-end">
                        <button type="submit" disabled={!canSave || isSaving} className={`${primaryButton} disabled:cursor-not-allowed disabled:opacity-50`}>
                            <FiSave className="h-4 w-4" /> {isSaving ? 'Saving…' : 'Adjust stock'}
                        </button>
                    </div>
                </>
            )}
        </form>
    );
}

export default function Adjustments() {
    const { can } = useAuth();
    const [search, setSearch] = useState('');
    const [query, setQuery] = useState('');
    const [type, setType] = useState('');
    const [dateFrom, setDateFrom] = useState('');
    const [dateTo, setDateTo] = useState('');
    const [page, setPage] = useState(1);
    const { items, meta, isLoading, error, reload } = useList('/adjustments', {
        search: query || undefined,
        type: type || undefined,
        date_from: dateFrom || undefined,
        date_to: dateTo || undefined,
        page,
        per_page: 10,
    });

    useEffect(() => {
        const timer = setTimeout(() => setQuery(search), 350);
        return () => clearTimeout(timer);
    }, [search]);

    const currentPage = meta?.current_page ?? 1;
    const perPage = meta?.per_page ?? 10;

    return (
        <div className="space-y-4">
            <PageHeader title="Stock Adjustment" subtitle="Correct a product's stock up or down and keep the before/after balance" />

            {can('adjustments.create') && (
                <div className="max-w-3xl">
                    <AdjustmentForm onSaved={() => { setPage(1); reload(); }} />
                </div>
            )}

            <div className="flex flex-wrap items-end gap-3 rounded-xl bg-white p-4 ring-1 ring-slate-200">
                <label className="min-w-[220px] flex-1">
                    <span className="mb-1 block text-xs font-medium text-slate-500">Search</span>
                    <input value={search} onChange={(event) => { setSearch(event.target.value); setPage(1); }} placeholder="Adjustment no, product, SKU…" className={filterInput} />
                </label>
                <label className="w-40">
                    <span className="mb-1 block text-xs font-medium text-slate-500">Type</span>
                    <select value={type} onChange={(event) => { setType(event.target.value); setPage(1); }} className={filterInput}>
                        <option value="">All</option>
                        <option value="increase">Increment</option>
                        <option value="decrease">Decrement</option>
                    </select>
                </label>
                <label className="w-44">
                    <span className="mb-1 block text-xs font-medium text-slate-500">From</span>
                    <DateInput value={dateFrom} max={dateTo || undefined} onChange={(event) => { setDateFrom(event.target.value); setPage(1); }} className={filterInput} />
                </label>
                <label className="w-44">
                    <span className="mb-1 block text-xs font-medium text-slate-500">To</span>
                    <DateInput value={dateTo} min={dateFrom || undefined} onChange={(event) => { setDateTo(event.target.value); setPage(1); }} className={filterInput} />
                </label>
            </div>

            <ErrorBanner message={error} />
            <Table
                columns={[
                    { label: 'SL' },
                    { label: 'Adjustment No' },
                    { label: 'Date' },
                    { label: 'Product' },
                    { label: 'Shop' },
                    { label: 'Type' },
                    { label: 'Quantity' },
                    { label: 'Before' },
                    { label: 'Balance' },
                    { label: 'Reason' },
                    { label: 'By' },
                ]}
                isLoading={isLoading}
                isEmpty={items.length === 0}
                emptyText="No stock adjustments yet."
            >
                {items.map((row, index) => (
                    <tr key={row.id} className="text-center">
                        <td className="whitespace-nowrap px-4 py-3 font-medium">{(currentPage - 1) * perPage + index + 1}</td>
                        <td className="whitespace-nowrap px-4 py-3">{row.adjustment_no}</td>
                        <td className="whitespace-nowrap px-4 py-3">{row.adjustment_date}</td>
                        <td className="px-4 py-3 text-left">
                            <div className="font-medium">{row.product_name}</div>
                            <div className="text-xs text-slate-500">{row.product_sku}</div>
                        </td>
                        <td className="whitespace-nowrap px-4 py-3">{row.shop_name ?? '-'}</td>
                        <td className="px-4 py-3"><TypeBadge type={row.type} /></td>
                        <td className="px-4 py-3 font-medium">{row.type === 'increase' ? '+' : '−'}{row.quantity}</td>
                        <td className="px-4 py-3">{row.stock_before}</td>
                        <td className="px-4 py-3 font-semibold">{row.stock_after}</td>
                        <td className="px-4 py-3 text-left">{row.reason ?? '-'}</td>
                        <td className="whitespace-nowrap px-4 py-3">{row.created_by_name ?? '-'}</td>
                    </tr>
                ))}
            </Table>

            {meta && meta.last_page > 1 && (
                <div className="flex items-center justify-between text-sm">
                    <span className="text-slate-500">Page {meta.current_page} of {meta.last_page} · {meta.total} adjustments</span>
                    <div className="flex gap-2">
                        <button disabled={meta.current_page <= 1} onClick={() => setPage((current) => current - 1)} className={secondaryButton}>
                            <FiChevronLeft className="h-4 w-4" /> Previous
                        </button>
                        <button disabled={meta.current_page >= meta.last_page} onClick={() => setPage((current) => current + 1)} className={secondaryButton}>
                            Next <FiChevronRight className="h-4 w-4" />
                        </button>
                    </div>
                </div>
            )}
        </div>
    );
}
