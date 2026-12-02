import { useEffect, useMemo, useState } from "react";
import { FiLock, FiPlus, FiSearch, FiTrash2 } from "react-icons/fi";
import { api } from "../api";
import { useAuth } from "../auth";
import CreatableSelect, { optionCode } from "./CreatableSelect";
import {
    ErrorBanner,
    Field,
    inputClass,
    primaryButton,
    secondaryButton,
    useSubmit,
} from "./ui";

const makeKey = () =>
    globalThis.crypto?.randomUUID?.() ?? `${Date.now()}-${Math.random()}`;

const round2 = (value) => Math.round((Number(value) || 0) * 100) / 100;

function calculate(item) {
    const base = round2(
        (Number(item.quantity) || 0) * (Number(item.unit_cost) || 0),
    );
    const discount = round2(Math.min(Number(item.discount) || 0, base));

    return { base, discount, total: round2(base - discount) };
}

function RequiredLabel({ children }) {
    return (
        <>
            {children} <span className="text-red-600">*</span>
        </>
    );
}

const isPresent = (value) =>
    value !== "" && value !== null && value !== undefined;
const isNumber = (value) =>
    isPresent(value) && Number.isFinite(Number(value));

function validatePurchase(form, items) {
    const errors = {};

    if (!isPresent(form.purchase_date)) {
        errors.purchase_date = ["Purchase date is required."];
    }
    if (!isPresent(form.supplier_id)) {
        errors.supplier_id = ["Supplier is required."];
    }
    if (!isPresent(form.shop_id)) {
        errors.shop_id = ["Shop is required."];
    }
    if (!isPresent(form.payment_type_id)) {
        errors.payment_type_id = ["Payment type is required."];
    }
    if (!isPresent(form.paid_amount)) {
        errors.paid_amount = ["Paid amount is required."];
    } else if (!isNumber(form.paid_amount) || Number(form.paid_amount) < 0) {
        errors.paid_amount = ["Paid amount must be zero or greater."];
    }

    if (items.length === 0) {
        errors.items = ["Add at least one product."];
    }

    items.forEach((item, index) => {
        const prefix = `items.${index}`;

        if (
            !isNumber(item.quantity) ||
            !Number.isInteger(Number(item.quantity)) ||
            Number(item.quantity) < 1
        ) {
            errors[`${prefix}.quantity`] = ["Quantity must be at least 1."];
        }
        if (!isNumber(item.unit_cost) || Number(item.unit_cost) < 0) {
            errors[`${prefix}.unit_cost`] = [
                "Unit cost must be zero or greater.",
            ];
        }
        if (!isNumber(item.discount) || Number(item.discount) < 0) {
            errors[`${prefix}.discount`] = [
                "Discount must be zero or greater.",
            ];
        }
    });

    return errors;
}

export default function PurchaseForm({ purchase = null, onSaved, onCancel }) {
    const isEditing = Boolean(purchase);
    const { user, can } = useAuth();
    const isManager = user?.role === "manager";
    const today = new Date().toISOString().slice(0, 10);
    const [form, setForm] = useState(
        purchase
            ? {
                  purchase_no: purchase.purchase_no,
                  purchase_date: purchase.purchase_date,
                  supplier_id: purchase.supplier_id ? String(purchase.supplier_id) : "",
                  shop_id: purchase.shop_id ? String(purchase.shop_id) : "",
                  payment_type_id: purchase.payment_type_id ? String(purchase.payment_type_id) : "",
                  reference_no: purchase.reference_no ?? "",
                  note: purchase.note ?? "",
                  paid_amount: String(purchase.paid_amount ?? ""),
              }
            : {
                  purchase_no: "",
                  purchase_date: today,
                  supplier_id: "",
                  shop_id: isManager ? String(user.shop_id ?? "") : "",
                  payment_type_id: "",
                  reference_no: "",
                  note: "",
                  paid_amount: "",
              },
    );
    const [items, setItems] = useState(() =>
        (purchase?.items ?? []).map((item) => ({
            key: makeKey(),
            product_id: item.product_id,
            product_name: item.product_name,
            product_sku: item.product_sku,
            stock: 0,
            cost_price: item.unit_cost,
            selling_price: 0,
            quantity: item.quantity,
            unit_cost: item.unit_cost,
            discount: item.discount,
        })),
    );
    const [availableProducts, setAvailableProducts] = useState([]);
    const [productSearch, setProductSearch] = useState("");
    const [suppliers, setSuppliers] = useState([]);
    const [shops, setShops] = useState([]);
    const [paymentTypes, setPaymentTypes] = useState([]);
    const [productError, setProductError] = useState("");
    const [validationErrors, setValidationErrors] = useState({});
    const [validationMessage, setValidationMessage] = useState("");
    const { message, isSaving, submit, first } = useSubmit();

    const fieldError = (key) => validationErrors[key]?.[0] ?? first(key);
    const inputClassFor = (key, extra = "") =>
        `${fieldError(key) ? `${inputClass} border-red-500 focus:border-red-500 focus:ring-red-500` : inputClass} ${extra}`.trim();
    const clearValidationErrors = (key) => {
        setValidationErrors((current) =>
            Object.fromEntries(
                Object.entries(current).filter(
                    ([errorKey]) =>
                        errorKey !== key && !errorKey.startsWith(`${key}.`),
                ),
            ),
        );
        setValidationMessage("");
    };

    const availableShops = isManager
        ? shops.filter(
              (shop) => String(shop.id) === String(user.shop_id),
          )
        : shops;

    const handleOptionCreated = (type, option) => {
        const setters = {
            suppliers: setSuppliers,
            shops: setShops,
            payment_types: setPaymentTypes,
        };

        setters[type]?.((current) => [...current, option]);
    };

    useEffect(() => {
        Promise.all([api("/suppliers"), api("/shops"), api("/payment-types")])
            .then(([supplierResponse, shopResponse, paymentTypeResponse]) => {
                setSuppliers(supplierResponse.data);
                setShops(shopResponse.data);
                setPaymentTypes(paymentTypeResponse.data);
            })
            .catch(() => {});
    }, []);

    useEffect(() => {
        if (isEditing) {
            return;
        }
        api("/purchases/next-number", {
            params: { shop_id: form.shop_id || undefined },
        })
            .then((response) =>
                setForm((current) => ({
                    ...current,
                    purchase_no: response.data.purchase_no,
                })),
            )
            .catch(() => {});
    }, [form.shop_id]);

    useEffect(() => {
        if (!form.shop_id) {
            setAvailableProducts([]);
            return undefined;
        }

        setProductError("");
        api("/products/all", { params: { shop_id: form.shop_id } })
            .then((response) => setAvailableProducts(response.data))
            .catch((e) => {
                setAvailableProducts([]);
                setProductError(e.message);
            });

        return undefined;
    }, [form.shop_id]);

    const totals = useMemo(() => {
        const rows = items.map(calculate);
        const subtotal = round2(rows.reduce((sum, row) => sum + row.base, 0));
        const discount = round2(
            rows.reduce((sum, row) => sum + row.discount, 0),
        );
        const total = round2(subtotal - discount);
        return {
            subtotal,
            discount,
            total,
            paid: total,
            due: 0,
        };
    }, [items]);

    useEffect(() => {
        const paidAmount = totals.total.toFixed(2);
        setForm((current) =>
            current.paid_amount === paidAmount
                ? current
                : { ...current, paid_amount: paidAmount },
        );
    }, [totals.total]);

    const filteredProducts = useMemo(() => {
        const term = productSearch.trim().toLowerCase();
        if (!term) {
            return availableProducts;
        }

        return availableProducts.filter(
            (product) =>
                product.sku.toLowerCase().includes(term) ||
                product.name.toLowerCase().includes(term),
        );
    }, [availableProducts, productSearch]);

    const setField = (key, value) => {
        setForm((current) => ({ ...current, [key]: value }));
        clearValidationErrors(key);
    };
    const updateItem = (key, changes) => {
        setItems((current) =>
            current.map((item) =>
                item.key === key ? { ...item, ...changes } : item,
            ),
        );
        clearValidationErrors("items");
    };

    const addProduct = (product) => {
        if (items.some((item) => item.product_id === product.id)) {
            return;
        }

        clearValidationErrors("items");
        setItems((current) => [
            ...current,
            {
                key: makeKey(),
                product_id: product.id,
                product_name: product.name,
                product_sku: product.sku,
                stock: product.stock ?? 0,
                cost_price: product.cost_price ?? 0,
                selling_price: product.price ?? 0,
                quantity: 1,
                unit_cost: product.cost_price ?? 0,
                discount: 0,
            },
        ]);
    };

    const handleSubmit = (event) => {
        event.preventDefault();
        const errors = validatePurchase(form, items);
        setValidationErrors(errors);
        setValidationMessage(
            Object.keys(errors).length > 0
                ? "Please fix the highlighted fields."
                : "",
        );

        if (Object.keys(errors).length > 0) {
            return;
        }

        submit(async () => {
            await api(isEditing ? `/purchases/${purchase.id}` : "/purchases", {
                method: isEditing ? "PUT" : "POST",
                body: {
                    ...form,
                    supplier_id: form.supplier_id || null,
                    shop_id: form.shop_id || null,
                    payment_type_id: form.payment_type_id || null,
                    paid_amount: totals.total,
                    items: items.map(
                        ({
                            key: _key,
                            stock: _stock,
                            cost_price: _costPrice,
                            selling_price: _sellingPrice,
                            ...item
                        }) => ({
                            ...item,
                            quantity: Number(item.quantity),
                            unit_cost: Number(item.unit_cost),
                            discount: Number(item.discount),
                        }),
                    ),
                },
            });
            onSaved();
        });
    };

    return (
        <form onSubmit={handleSubmit} noValidate className="space-y-4">
            <div className="rounded-xl bg-white p-5 ring-1 ring-slate-200">
                <h2 className="mb-4 text-base font-semibold">
                    Purchase Information
                </h2>
                <p className="mb-4 rounded-md italic bg-amber-50 px-3 py-2 text-sm text-amber-800">
                    এটি একটি অপেক্ষমাণ ক্রয় আদেশ (Purchase Order) হিসেবে
                    সংরক্ষিত হবে। সুপার অ্যাডমিনের অনুমোদন সম্পন্ন হওয়ার পর
                    স্টকের পরিমাণ হালনাগাদ(Update) করা হবে।
                </p>
                <ErrorBanner message={validationMessage || message} />
                <div className="grid gap-4 md:grid-cols-3">
                    <Field label="Purchase No">
                        <input
                            value={form.purchase_no}
                            readOnly
                            className={`${inputClass} bg-slate-50`}
                        />
                    </Field>
                    <Field
                        label={<RequiredLabel>Purchase Date</RequiredLabel>}
                        error={fieldError("purchase_date")}
                    >
                        <input
                            type="date"
                            required
                            value={form.purchase_date}
                            onChange={(event) =>
                                setField("purchase_date", event.target.value)
                            }
                            className={inputClassFor("purchase_date")}
                        />
                    </Field>
                    <Field
                        label={<RequiredLabel>Supplier</RequiredLabel>}
                        error={fieldError("supplier_id")}
                    >
                        <CreatableSelect
                            value={form.supplier_id}
                            required
                            invalid={Boolean(fieldError("supplier_id"))}
                            options={suppliers}
                            endpoint="/suppliers"
                            canCreate={can("suppliers.create")}
                            onCreated={(option) =>
                                handleOptionCreated("suppliers", option)
                            }
                            onChange={(value) =>
                                setField("supplier_id", value)
                            }
                            placeholder="Select supplier"
                        />
                    </Field>
                    <Field
                        label={<RequiredLabel>Shop</RequiredLabel>}
                        error={fieldError("shop_id")}
                    >
                        <CreatableSelect
                            value={form.shop_id}
                            required
                            disabled={isManager || isEditing}
                            invalid={Boolean(fieldError("shop_id"))}
                            options={availableShops}
                            endpoint="/shops"
                            canCreate={can("shops.create") && !isManager}
                            createPayload={(name) => optionCode(name, "SHOP", 3)}
                            onCreated={(option) =>
                                handleOptionCreated("shops", option)
                            }
                            onChange={(value) => {
                                setField("shop_id", value);
                                setItems([]);
                                setProductSearch("");
                                clearValidationErrors("items");
                            }}
                            placeholder={
                                isManager && !user.shop_id
                                    ? "No shop assigned"
                                    : "Select shop"
                            }
                        />
                    </Field>
                    <Field
                        label={<RequiredLabel>Payment Type</RequiredLabel>}
                        error={fieldError("payment_type_id")}
                    >
                        <CreatableSelect
                            value={form.payment_type_id}
                            required
                            invalid={Boolean(fieldError("payment_type_id"))}
                            options={paymentTypes}
                            endpoint="/payment-types"
                            canCreate={can("payment_types.create")}
                            createPayload={(name) => optionCode(name, "PAY")}
                            onCreated={(option) =>
                                handleOptionCreated("payment_types", option)
                            }
                            onChange={(value) =>
                                setField("payment_type_id", value)
                            }
                            placeholder="Select payment type"
                        />
                    </Field>
                    <Field label="Reference No" error={first("reference_no")}>
                        <input
                            value={form.reference_no}
                            onChange={(event) =>
                                setField("reference_no", event.target.value)
                            }
                            className={inputClass}
                        />
                    </Field>
                    <Field
                        label={<RequiredLabel>Paid Amount</RequiredLabel>}
                        error={fieldError("paid_amount")}
                    >
                        <input
                            type="number"
                            min="0"
                            step="0.01"
                            required
                            readOnly
                            value={form.paid_amount}
                            className={inputClassFor(
                                "paid_amount",
                                "bg-slate-50",
                            )}
                        />
                        <span className="mt-1 block text-xs font-normal text-slate-500">
                            Auto-filled from Grand Total.
                        </span>
                    </Field>
                    <Field label="Note" error={first("note")}>
                        <input
                            value={form.note}
                            onChange={(event) =>
                                setField("note", event.target.value)
                            }
                            className={inputClass}
                        />
                    </Field>
                </div>
            </div>

            <div className="rounded-xl bg-white p-5 ring-1 ring-slate-200">
                <div className="mb-4 flex items-center justify-between gap-3">
                    <div>
                        <h2 className="text-base font-semibold">
                            Purchased Products
                        </h2>
                        <p className="text-sm text-slate-500">
                            Select from the shop product list. Unit cost is
                            filled from the selling price.
                        </p>
                    </div>
                    <ErrorBanner message={fieldError("items")} />
                </div>
                <ErrorBanner message={productError} />

                <div className="grid gap-5 lg:grid-cols-3">
                    <div className="bg-slate-100 p-3 rounded-lg">
                        <div className="mb-3 flex flex-wrap items-center justify-between gap-2">
                            <h3 className="text-sm font-semibold">Product</h3>
                            <div className="relative w-full sm:w-64">
                                <FiSearch className="pointer-events-none absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-slate-400" />
                                <input
                                    value={productSearch}
                                    onChange={(event) =>
                                        setProductSearch(event.target.value)
                                    }
                                    placeholder="Search code or name…"
                                    className={`${inputClass} pl-9`}
                                />
                            </div>
                        </div>
                        <div className="max-h-[420px] space-y-2 overflow-y-auto rounded-lg bg-slate-50 p-2 ring-1 ring-slate-200">
                            {!form.shop_id ? (
                                <p className="px-3 py-6 text-center text-sm text-slate-500">
                                    Select a shop to load its products.
                                </p>
                            ) : filteredProducts.length === 0 ? (
                                <p className="px-3 py-6 text-center text-sm text-slate-500">
                                    {productSearch
                                        ? "No products match your search."
                                        : "No products found for this shop."}
                                </p>
                            ) : (
                                filteredProducts.map((product) => {
                                    const added = items.some(
                                        (item) =>
                                            item.product_id === product.id,
                                    );
                                    return (
                                        <div
                                            key={product.id}
                                            className="flex items-center justify-between gap-3 rounded-lg bg-white p-3 ring-1 ring-slate-200"
                                        >
                                            <div className="min-w-0">
                                                <div className="flex flex-wrap items-center gap-2">
                                                    <span className="rounded bg-slate-100 px-2 py-0.5 text-xs font-medium text-slate-600">
                                                        {product.sku}
                                                    </span>
                                                    <span className="truncate text-sm font-medium">
                                                        {product.name}
                                                    </span>
                                                </div>
                                                <div className="mt-1 text-xs text-slate-500">
                                                    Stock: {product.stock} · Cost
                                                    Price:{" "}
                                                    {Number(
                                                        product.cost_price ?? 0,
                                                    ).toFixed(2)}{" "}
                                                    · Selling Price:{" "}
                                                    {Number(
                                                        product.price ?? 0,
                                                    ).toFixed(2)}
                                                </div>
                                            </div>
                                            <button
                                                type="button"
                                                disabled={added}
                                                onClick={() =>
                                                    addProduct(product)
                                                }
                                                className="inline-flex h-8 shrink-0 items-center gap-1 rounded-md border border-indigo-200 bg-white px-2.5 text-xs font-medium text-indigo-600 hover:bg-indigo-50 disabled:cursor-not-allowed disabled:opacity-40"
                                            >
                                                <FiPlus className="h-3.5 w-3.5" />{" "}
                                                {added ? "Added" : "Add"}
                                            </button>
                                        </div>
                                    );
                                })
                            )}
                        </div>
                    </div>

                    <div className="lg:col-span-2">
                        <div className="mb-3 flex items-center justify-between">
                            <h3 className="text-sm font-semibold">
                                Purchased Products
                            </h3>
                            <span className="text-xs text-slate-500">
                                {items.length} selected
                            </span>
                        </div>
                        <div className="max-h-[420px] space-y-2 overflow-y-auto pr-1">
                            {items.length === 0 && (
                                <p className="rounded-lg border border-dashed border-slate-300 px-3 py-8 text-center text-sm text-slate-400">
                                    Add products from the product list.
                                </p>
                            )}
                            {items.map((item, index) => {
                                const row = calculate(item);
                                const isLocked = Number(item.stock) > 0;
                                const itemError = (field) =>
                                    fieldError(`items.${index}.${field}`);
                                const itemInputClass = (field) =>
                                    inputClassFor(
                                        `items.${index}.${field}`,
                                        "disabled:bg-slate-50 disabled:text-slate-500",
                                    );
                                const hasItemError = [
                                    "quantity",
                                    "unit_cost",
                                    "discount",
                                ].some((field) => itemError(field));
                                return (
                                    <div
                                        key={item.key}
                                        className={`flex flex-wrap items-end gap-3 rounded-lg border bg-white p-3 lg:flex-nowrap ${
                                            hasItemError
                                                ? "border-red-300"
                                                : "border-slate-200"
                                        }`}
                                    >
                                        <div className="min-w-[160px] flex-1">
                                            <div className="flex items-center gap-1.5 truncate text-sm font-medium">
                                                <span className="truncate">
                                                    {item.product_name}
                                                </span>
                                                {isLocked && (
                                                    <FiLock className="h-3.5 w-3.5 shrink-0 text-slate-400" />
                                                )}
                                            </div>
                                            <div className="text-xs text-slate-500">
                                                {item.product_sku} · Stock:{" "}
                                                {item.stock} · Cost Price:{" "}
                                                {Number(
                                                    item.cost_price ?? 0,
                                                ).toFixed(2)}{" "}
                                                · Selling Price:{" "}
                                                {Number(
                                                    item.selling_price ?? 0,
                                                ).toFixed(2)}
                                            </div>
                                        </div>
                                        <label className="w-20 shrink-0 text-xs font-medium text-slate-500">
                                            <RequiredLabel>Qty</RequiredLabel>
                                            <input
                                                type="number"
                                                min="1"
                                                step="1"
                                                required
                                                value={item.quantity}
                                                disabled={isLocked}
                                                aria-invalid={Boolean(
                                                    itemError("quantity"),
                                                )}
                                                onChange={(event) =>
                                                    updateItem(item.key, {
                                                        quantity:
                                                            event.target.value,
                                                    })
                                                }
                                                className={itemInputClass(
                                                    "quantity",
                                                )}
                                            />
                                            {itemError("quantity") && (
                                                <span className="mt-1 block text-xs font-normal text-red-600">
                                                    {itemError("quantity")}
                                                </span>
                                            )}
                                        </label>
                                        <label className="w-28 shrink-0 text-xs font-medium text-slate-500">
                                            <RequiredLabel>
                                                Unit Cost
                                            </RequiredLabel>
                                            <input
                                                type="number"
                                                min="0"
                                                step="0.01"
                                                required
                                                value={item.unit_cost}
                                                disabled={isLocked}
                                                aria-invalid={Boolean(
                                                    itemError("unit_cost"),
                                                )}
                                                onChange={(event) =>
                                                    updateItem(item.key, {
                                                        unit_cost:
                                                            event.target.value,
                                                    })
                                                }
                                                className={itemInputClass(
                                                    "unit_cost",
                                                )}
                                            />
                                            {itemError("unit_cost") && (
                                                <span className="mt-1 block text-xs font-normal text-red-600">
                                                    {itemError("unit_cost")}
                                                </span>
                                            )}
                                        </label>
                                        <label className="w-28 shrink-0 text-xs font-medium text-slate-500">
                                            <RequiredLabel>
                                                Discount
                                            </RequiredLabel>
                                            <input
                                                type="number"
                                                min="0"
                                                step="0.01"
                                                required
                                                value={item.discount}
                                                disabled={isLocked}
                                                aria-invalid={Boolean(
                                                    itemError("discount"),
                                                )}
                                                onChange={(event) =>
                                                    updateItem(item.key, {
                                                        discount:
                                                            event.target.value,
                                                    })
                                                }
                                                className={itemInputClass(
                                                    "discount",
                                                )}
                                            />
                                            {itemError("discount") && (
                                                <span className="mt-1 block text-xs font-normal text-red-600">
                                                    {itemError("discount")}
                                                </span>
                                            )}
                                        </label>
                                        <div className="w-28 shrink-0 text-right">
                                            <div className="text-xs text-slate-500">
                                                Amount
                                            </div>
                                            <div className="font-semibold">
                                                {row.total.toFixed(2)}
                                            </div>
                                        </div>
                                        {!isLocked && (
                                            <button
                                                type="button"
                                                onClick={() =>
                                                    setItems((current) =>
                                                        current.filter(
                                                            (rowItem) =>
                                                                rowItem.key !==
                                                                item.key,
                                                        ),
                                                    )
                                                }
                                                className="shrink-0 rounded p-1 text-red-500 hover:bg-red-50"
                                                aria-label="Remove product"
                                            >
                                                <FiTrash2 className="h-4 w-4" />
                                            </button>
                                        )}
                                    </div>
                                );
                            })}
                        </div>
                    </div>
                </div>

                <div className="mt-5 flex flex-col items-end gap-1 border-t pt-4 text-sm">
                    <div className="w-64 flex justify-between">
                        <span className="text-slate-500">Subtotal</span>
                        <span>{totals.subtotal.toFixed(2)}</span>
                    </div>
                    <div className="w-64 flex justify-between">
                        <span className="text-slate-500">Discount</span>
                        <span>-{totals.discount.toFixed(2)}</span>
                    </div>
                    <div className="w-64 flex justify-between text-base font-semibold">
                        <span>Grand Total</span>
                        <span>{totals.total.toFixed(2)}</span>
                    </div>
                    <div className="w-64 flex justify-between text-emerald-700">
                        <span>Paid</span>
                        <span>{totals.paid.toFixed(2)}</span>
                    </div>
                    <div className="w-64 flex justify-between text-amber-700">
                        <span>Due</span>
                        <span>{totals.due.toFixed(2)}</span>
                    </div>
                </div>
            </div>

            <div className="flex justify-end gap-2">
                <button
                    type="button"
                    onClick={onCancel}
                    className={secondaryButton}
                >
                    Back to list
                </button>
                <button
                    type="submit"
                    disabled={isSaving}
                    className={primaryButton}
                >
                    {isSaving ? "Saving…" : isEditing ? "Update Purchase Order" : "Create Purchase Order"}
                </button>
            </div>
        </form>
    );
}
