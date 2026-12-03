import { useEffect, useMemo, useState } from 'react';
import { FiArrowLeft, FiArrowRight, FiChevronLeft, FiChevronRight, FiEye, FiPlus, FiSearch, FiTrash2, FiX } from 'react-icons/fi';
import { api } from '../api';
import { useAuth } from '../auth';
import Modal from '../components/Modal';
import { Badge, ErrorBanner, Field, inputClass, PageHeader, primaryButton, secondaryButton, Table, useList } from '../components/ui';

const money = (value) => Number(value ?? 0).toFixed(2);
const filterInput = 'w-full rounded-md border border-slate-300 px-3 py-2 text-sm focus:border-indigo-500 focus:outline-none focus:ring-1 focus:ring-indigo-500';
const today = () => new Date().toISOString().slice(0, 10);

/** `reserved` is shown only when reviewing a new transfer; saved transfers record the stock at that time. */
function ItemsTable({ items, review = false }) {
    return (
        <div className="overflow-x-auto rounded-lg ring-1 ring-slate-200">
            <table className="min-w-[640px] w-full text-sm">
                <thead className="bg-slate-50 text-left text-xs uppercase text-slate-500">
                    <tr>
                        <th className="px-3 py-2">Product</th>
                        <th className="px-3 py-2 text-right">Cost</th>
                        <th className="px-3 py-2 text-right">Price</th>
                        <th className="px-3 py-2 text-right">Stock</th>
                        {review && <th className="px-3 py-2 text-right">Already allocated</th>}
                        <th className="px-3 py-2 text-right">Transfer</th>
                        {review && <th className="px-3 py-2 text-right">Left to allocate</th>}
                    </tr>
                </thead>
                <tbody className="divide-y divide-slate-100">
                    {items.map((item) => (
                        <tr key={item.key ?? item.id}>
                            <td className="px-3 py-2">
                                <div className="font-medium">{item.name}</div>
                                <div className="text-xs text-slate-500">{item.sku}</div>
                            </td>
                            <td className="px-3 py-2 text-right">{money(item.cost_price)}</td>
                            <td className="px-3 py-2 text-right">{money(item.price)}</td>
                            <td className="px-3 py-2 text-right">{item.stock_before}</td>
                            {review && <td className="px-3 py-2 text-right">{item.reserved}</td>}
                            <td className="px-3 py-2 text-right font-semibold text-indigo-700">{item.quantity}</td>
                            {review && <td className="px-3 py-2 text-right">{item.stock_before - item.reserved - item.quantity}</td>}
                        </tr>
                    ))}
                </tbody>
            </table>
        </div>
    );
}

function TransferForm({ onSaved, onCancel }) {
    const { user } = useAuth();
    const isManager = user?.role === 'manager';
    const [shops, setShops] = useState([]);
    const [fromShopId, setFromShopId] = useState(isManager ? String(user.shop_id ?? '') : '');
    const [toShopId, setToShopId] = useState('');
    const [transferDate, setTransferDate] = useState(today());
    const [note, setNote] = useState('');
    const [products, setProducts] = useState([]);
    const [isLoadingProducts, setIsLoadingProducts] = useState(false);
    const [productSearch, setProductSearch] = useState('');
    const [rows, setRows] = useState([]);
    const [isReviewing, setIsReviewing] = useState(false);
    const [isSaving, setIsSaving] = useState(false);
    const [error, setError] = useState('');
    const [errors, setErrors] = useState({});

    useEffect(() => {
        api('/shops').then((response) => setShops(response.data ?? [])).catch((e) => setError(e.message));
    }, []);

    useEffect(() => {
        setRows([]);
        setProducts([]);
        if (!fromShopId) return undefined;

        let active = true;
        setIsLoadingProducts(true);
        api('/products/all', { params: { shop_id: fromShopId } })
            .then((response) => {
                // Only the shop's own products with unreserved stock can be transferred.
                if (active) setProducts((response.data ?? []).filter((product) => !product.on_behalf_of && Number(product.sellable_stock) > 0));
            })
            .catch((e) => active && setError(e.message))
            .finally(() => active && setIsLoadingProducts(false));

        return () => {
            active = false;
        };
    }, [fromShopId]);

    const fromShop = shops.find((shop) => String(shop.id) === String(fromShopId));
    const toShop = shops.find((shop) => String(shop.id) === String(toShopId));
    const selectedIds = new Set(rows.map((row) => row.product.id));

    const matches = useMemo(() => {
        const term = productSearch.trim().toLowerCase();
        return products
            .filter((product) => !selectedIds.has(product.id))
            .filter((product) => !term || product.name.toLowerCase().includes(term) || product.sku.toLowerCase().includes(term))
            .slice(0, 50);
    }, [products, productSearch, rows]);

    // New rows start at the full available stock; the quantity can still be changed.
    const addProduct = (product) => setRows((current) => [...current, { product, quantity: Number(product.sellable_stock) }]);
    const removeProduct = (id) => setRows((current) => current.filter((row) => row.product.id !== id));
    const setQuantity = (id, value) => setRows((current) => current.map((row) => (
        row.product.id === id ? { ...row, quantity: value === '' ? '' : Math.max(0, Math.floor(Number(value))) } : row
    )));

    const rowProblem = (row) => {
        const quantity = Number(row.quantity);
        if (!quantity || quantity < 1) return 'Enter a quantity';
        if (quantity > Number(row.product.sellable_stock)) return `Only ${row.product.sellable_stock} available`;
        return '';
    };

    const canReview = fromShopId && toShopId && rows.length > 0 && rows.every((row) => !rowProblem(row));
    const totalQuantity = rows.reduce((sum, row) => sum + Number(row.quantity || 0), 0);

    const reviewItems = rows.map((row) => ({
        key: row.product.id,
        name: row.product.name,
        sku: row.product.sku,
        cost_price: row.product.cost_price,
        price: row.product.price,
        stock_before: Number(row.product.stock),
        reserved: Number(row.product.reserved_stock ?? 0),
        quantity: Number(row.quantity),
    }));

    const confirm = async () => {
        setIsSaving(true);
        setError('');
        setErrors({});
        try {
            await api('/transfers', {
                method: 'POST',
                body: {
                    from_shop_id: fromShopId || null,
                    to_shop_id: toShopId,
                    transfer_date: transferDate,
                    note: note || null,
                    items: rows.map((row) => ({ product_id: row.product.id, quantity: Number(row.quantity) })),
                },
            });
            onSaved();
        } catch (e) {
            setIsReviewing(false);
            setErrors(e.errors ?? {});
            setError(e.message);
        } finally {
            setIsSaving(false);
        }
    };

    const first = (key) => errors[key]?.[0];

    return (
        <div className="space-y-4">
            <ErrorBanner message={error} />

            <div className="grid gap-4 rounded-xl bg-white p-5 ring-1 ring-slate-200 sm:grid-cols-2 lg:grid-cols-4">
                <Field label="From shop" error={first('from_shop_id')}>
                    <select value={fromShopId} onChange={(e) => setFromShopId(e.target.value)} disabled={isManager} className={`${inputClass} disabled:bg-slate-50`}>
                        <option value="">Select shop</option>
                        {shops.map((shop) => <option key={shop.id} value={shop.id}>{shop.name}</option>)}
                    </select>
                </Field>
                <Field label="To shop" error={first('to_shop_id')}>
                    <select value={toShopId} onChange={(e) => setToShopId(e.target.value)} className={inputClass}>
                        <option value="">Select shop</option>
                        {shops.filter((shop) => String(shop.id) !== String(fromShopId)).map((shop) => (
                            <option key={shop.id} value={shop.id}>{shop.name}</option>
                        ))}
                    </select>
                </Field>
                <Field label="Date">
                    <input type="date" value={transferDate} onChange={(e) => setTransferDate(e.target.value)} className={inputClass} />
                </Field>
                <Field label="Note (optional)">
                    <input value={note} onChange={(e) => setNote(e.target.value)} className={inputClass} placeholder="Reason or reference" />
                </Field>
            </div>

            <div className="grid gap-4 lg:grid-cols-2">
                <div className="rounded-xl bg-white p-5 ring-1 ring-slate-200">
                    <h2 className="text-sm font-semibold text-slate-900">Products in stock</h2>
                    <p className="mb-3 text-xs text-slate-500">Only products with available stock at the sending shop are listed.</p>
                    <div className="relative mb-3">
                        <FiSearch className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-slate-400" />
                        <input
                            type="search"
                            value={productSearch}
                            onChange={(e) => setProductSearch(e.target.value)}
                            placeholder="Search name or code…"
                            disabled={!fromShopId}
                            className={`${filterInput} pl-9 disabled:bg-slate-50`}
                        />
                    </div>
                    <div className="max-h-96 divide-y divide-slate-100 overflow-y-auto rounded-lg ring-1 ring-slate-200">
                        {!fromShopId && <p className="p-4 text-center text-sm text-slate-400">Choose the sending shop first.</p>}
                        {fromShopId && isLoadingProducts && <p className="p-4 text-center text-sm text-slate-400">Loading products…</p>}
                        {fromShopId && !isLoadingProducts && matches.length === 0 && (
                            <p className="p-4 text-center text-sm text-slate-400">No products with stock found.</p>
                        )}
                        {matches.map((product) => (
                            <button
                                key={product.id}
                                type="button"
                                onClick={() => addProduct(product)}
                                className="flex w-full items-center justify-between gap-3 px-3 py-2 text-left text-sm hover:bg-slate-50"
                            >
                                <span className="min-w-0">
                                    <span className="block truncate font-medium">{product.name}</span>
                                    <span className="text-xs text-slate-500">{product.sku} · Price {money(product.price)}</span>
                                </span>
                                <span className="flex shrink-0 items-center gap-2">
                                    <Badge tone="green">{product.sellable_stock} available</Badge>
                                    <FiPlus className="h-4 w-4 text-indigo-600" />
                                </span>
                            </button>
                        ))}
                    </div>
                </div>

                <div className="rounded-xl bg-white p-5 ring-1 ring-slate-200">
                    <h2 className="text-sm font-semibold text-slate-900">Items to transfer</h2>
                    <p className="mb-3 text-xs text-slate-500">{rows.length} product(s) · {totalQuantity} unit(s)</p>
                    {first('items') && <p className="mb-2 text-xs text-red-600">{first('items')}</p>}
                    <div className="max-h-96 divide-y divide-slate-100 overflow-y-auto rounded-lg ring-1 ring-slate-200">
                        {rows.length === 0 && <p className="p-4 text-center text-sm text-slate-400">Pick products from the list.</p>}
                        {rows.map((row, index) => {
                            const problem = rowProblem(row) || first(`items.${index}.quantity`) || first(`items.${index}.product_id`);
                            return (
                                <div key={row.product.id} className="flex items-center gap-3 px-3 py-2 text-sm">
                                    <div className="min-w-0 flex-1">
                                        <div className="truncate font-medium">{row.product.name}</div>
                                        <div className="text-xs text-slate-500">{row.product.sku} · Available {row.product.sellable_stock}</div>
                                        {problem && <div className="text-xs text-red-600">{problem}</div>}
                                    </div>
                                    <input
                                        type="number"
                                        min="1"
                                        max={row.product.sellable_stock}
                                        value={row.quantity}
                                        onChange={(e) => setQuantity(row.product.id, e.target.value)}
                                        aria-label={`Quantity of ${row.product.name}`}
                                        className="w-20 rounded-md border border-slate-300 px-2 py-1.5 text-right text-sm focus:border-indigo-500 focus:outline-none focus:ring-1 focus:ring-indigo-500"
                                    />
                                    <button type="button" onClick={() => removeProduct(row.product.id)} aria-label="Remove" className="rounded p-1 text-slate-400 hover:bg-red-50 hover:text-red-600">
                                        <FiTrash2 className="h-4 w-4" />
                                    </button>
                                </div>
                            );
                        })}
                    </div>
                </div>
            </div>

            <div className="flex justify-end gap-2">
                <button type="button" onClick={onCancel} className={secondaryButton}><FiX className="h-4 w-4" /> Cancel</button>
                <button type="button" onClick={() => setIsReviewing(true)} disabled={!canReview} className={primaryButton}>
                    Review transfer <FiArrowRight className="h-4 w-4" />
                </button>
            </div>

            {isReviewing && (
                <Modal title="Confirm transfer" size="lg" onClose={() => !isSaving && setIsReviewing(false)}>
                    <div className="mb-4 flex flex-wrap items-center gap-3 rounded-lg bg-slate-50 px-4 py-3 text-sm">
                        <span className="font-semibold">{fromShop?.name}</span>
                        <FiArrowRight className="h-4 w-4 text-slate-400" />
                        <span className="font-semibold">{toShop?.name}</span>
                        <span className="ml-auto text-slate-500">{transferDate} · {totalQuantity} unit(s)</span>
                    </div>
                    <ItemsTable items={reviewItems} review />
                    {note && <p className="mt-3 text-sm text-slate-600">Note: {note}</p>}
                    <p className="mt-4 rounded-md bg-amber-50 px-3 py-2 text-sm text-amber-800">
                        Stock stays with {fromShop?.name}. {toShop?.name} can only sell these quantities, on behalf of {fromShop?.name}, and each sale reduces {fromShop?.name}&apos;s stock. These units are reserved, so {fromShop?.name} cannot sell them meanwhile.
                    </p>
                    <div className="mt-5 flex justify-end gap-2">
                        <button type="button" onClick={() => setIsReviewing(false)} disabled={isSaving} className={secondaryButton}>
                            <FiArrowLeft className="h-4 w-4" /> Back to edit
                        </button>
                        <button type="button" onClick={confirm} disabled={isSaving} className={primaryButton}>
                            {isSaving ? 'Transferring…' : 'Confirm transfer'}
                        </button>
                    </div>
                </Modal>
            )}
        </div>
    );
}

export default function Transfers() {
    const { can, user } = useAuth();
    const isManager = user?.role === 'manager';
    const [isCreating, setIsCreating] = useState(false);
    const [details, setDetails] = useState(null);
    const [shops, setShops] = useState([]);
    const [search, setSearch] = useState('');
    const [query, setQuery] = useState('');
    const [dateFrom, setDateFrom] = useState('');
    const [dateTo, setDateTo] = useState('');
    const [shopId, setShopId] = useState('');
    const [page, setPage] = useState(1);
    const { items, meta, isLoading, error, reload, setError } = useList('/transfers', {
        search: query || undefined,
        date_from: dateFrom || undefined,
        date_to: dateTo || undefined,
        shop_id: shopId || undefined,
        page,
        per_page: 10,
    });

    useEffect(() => {
        const timer = setTimeout(() => setQuery(search), 350);
        return () => clearTimeout(timer);
    }, [search]);

    useEffect(() => {
        if (isManager) return;
        api('/shops').then((response) => setShops(response.data ?? [])).catch(() => {});
    }, [isManager]);

    const hasFilters = Boolean(search || dateFrom || dateTo || shopId);
    const clearFilters = () => {
        setSearch('');
        setQuery('');
        setDateFrom('');
        setDateTo('');
        setShopId('');
        setPage(1);
    };

    const openDetails = async (id) => {
        try {
            const response = await api(`/transfers/${id}`);
            setDetails(response.data);
        } catch (e) {
            setError(e.message);
        }
    };

    const currentPage = meta?.current_page ?? 1;
    const perPage = meta?.per_page ?? 10;

    if (isCreating) {
        return (
            <div className="space-y-4">
                <PageHeader title="New Transfer" subtitle="Let another shop sell some of your stock, which stays with you until it is sold">
                    <button onClick={() => setIsCreating(false)} className={secondaryButton}>
                        <FiArrowLeft className="h-4 w-4" /> Back
                    </button>
                </PageHeader>
                <TransferForm onSaved={() => { setIsCreating(false); reload(); }} onCancel={() => setIsCreating(false)} />
            </div>
        );
    }

    return (
        <div className="space-y-4">
            <PageHeader title="Transfers" subtitle={meta ? `${meta.total} transfers` : 'Stock transfers between shops'}>
                {can('transfers.create') && (
                    <button onClick={() => setIsCreating(true)} className={primaryButton}>
                        <FiPlus className="h-4 w-4" /> New Transfer
                    </button>
                )}
            </PageHeader>

            <div className="flex flex-wrap items-end gap-3 rounded-xl bg-white p-4 ring-1 ring-slate-200">
                <label className="min-w-[220px] flex-1">
                    <span className="mb-1 block text-xs font-medium text-slate-500">Search</span>
                    <div className="relative">
                        <FiSearch className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-slate-400" />
                        <input type="search" placeholder="Transfer No…" value={search} onChange={(e) => { setSearch(e.target.value); setPage(1); }} className={`${filterInput} pl-9`} />
                    </div>
                </label>
                {!isManager && (
                    <label className="w-48">
                        <span className="mb-1 block text-xs font-medium text-slate-500">Shop (from or to)</span>
                        <select value={shopId} onChange={(e) => { setShopId(e.target.value); setPage(1); }} className={filterInput}>
                            <option value="">All shops</option>
                            {shops.map((shop) => <option key={shop.id} value={shop.id}>{shop.name}</option>)}
                        </select>
                    </label>
                )}
                <label className="w-44">
                    <span className="mb-1 block text-xs font-medium text-slate-500">Date from</span>
                    <input type="date" value={dateFrom} max={dateTo || undefined} onChange={(e) => { setDateFrom(e.target.value); setPage(1); }} className={filterInput} />
                </label>
                <label className="w-44">
                    <span className="mb-1 block text-xs font-medium text-slate-500">Date to</span>
                    <input type="date" value={dateTo} min={dateFrom || undefined} onChange={(e) => { setDateTo(e.target.value); setPage(1); }} className={filterInput} />
                </label>
                {hasFilters && (
                    <button type="button" onClick={clearFilters} className="inline-flex items-center gap-1 rounded-md border border-slate-300 px-3 py-2 text-sm font-medium text-slate-600 transition hover:bg-slate-50">
                        <FiX className="h-4 w-4" /> Clear
                    </button>
                )}
            </div>

            <ErrorBanner message={error} />
            <Table
                columns={[{ label: 'SL' }, { label: 'Transfer No' }, { label: 'Date' }, { label: 'From' }, { label: 'To' }, { label: 'Units' }, { label: 'By' }, { label: 'Action' }]}
                isLoading={isLoading}
                isEmpty={items.length === 0}
                emptyText="No transfers yet."
            >
                {items.map((transfer, index) => (
                    <tr key={transfer.id} className="text-center">
                        <td className="whitespace-nowrap px-4 py-3 font-medium">{(currentPage - 1) * perPage + index + 1}</td>
                        <td className="whitespace-nowrap px-4 py-3">
                            <button onClick={() => openDetails(transfer.id)} className="font-medium hover:text-indigo-600">{transfer.transfer_no}</button>
                        </td>
                        <td className="whitespace-nowrap px-4 py-3">{transfer.transfer_date}</td>
                        <td className="whitespace-nowrap px-4 py-3">{transfer.from_shop_name ?? '-'}</td>
                        <td className="whitespace-nowrap px-4 py-3">{transfer.to_shop_name ?? '-'}</td>
                        <td className="px-4 py-3">{transfer.total_quantity}</td>
                        <td className="whitespace-nowrap px-4 py-3">{transfer.created_by_name ?? '-'}</td>
                        <td className="px-4 py-3">
                            <button onClick={() => openDetails(transfer.id)} className="inline-flex h-8 items-center gap-1 rounded-md border border-slate-200 bg-white px-2.5 text-xs font-medium text-slate-600 hover:bg-slate-50">
                                <FiEye className="h-3.5 w-3.5" /> Details
                            </button>
                        </td>
                    </tr>
                ))}
            </Table>

            {meta && meta.last_page > 1 && (
                <div className="flex items-center justify-between text-sm">
                    <span className="text-slate-500">Page {meta.current_page} of {meta.last_page} · {meta.total} transfers</span>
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

            {details && (
                <Modal title={`Transfer ${details.transfer_no}`} size="lg" onClose={() => setDetails(null)}>
                    <div className="mb-4 grid gap-3 text-sm sm:grid-cols-4">
                        <div><span className="text-slate-500">Date</span><div className="font-medium">{details.transfer_date}</div></div>
                        <div><span className="text-slate-500">From</span><div className="font-medium">{details.from_shop_name ?? '-'}</div></div>
                        <div><span className="text-slate-500">To</span><div className="font-medium">{details.to_shop_name ?? '-'}</div></div>
                        <div><span className="text-slate-500">By</span><div className="font-medium">{details.created_by_name ?? '-'}</div></div>
                    </div>
                    <ItemsTable items={details.items.map((item) => ({ ...item, name: item.product_name, sku: item.product_sku }))} />
                    {details.note && <p className="mt-3 text-sm text-slate-600">Note: {details.note}</p>}
                    <p className="mt-3 text-xs text-slate-500">{details.to_shop_name} sells these products on behalf of {details.from_shop_name}. The stock stays with {details.from_shop_name}.</p>
                </Modal>
            )}
        </div>
    );
}
