import { useEffect, useState } from 'react';
import { api } from './api';

export const defaultPosSettings = {
    invoice_width_mm: 76,
    font_size: 5.5,
    line_height: 1.15,
    font_weight: 700,
    letter_spacing: 0.25,
    padding_left_mm: 1,
    padding_right_mm: 7,
    footer_text: 'Thank you for your purchase.',
};

/**
 * Fetches one shop's invoice layout, falling back to the defaults when the request fails
 * so a receipt can always be printed.
 */
export async function fetchPosSettings(shopId) {
    try {
        const response = await api('/pos-settings', { params: { shop_id: shopId || undefined } });
        return { ...defaultPosSettings, ...response.data };
    } catch {
        return defaultPosSettings;
    }
}

/** Loads the invoice layout for a shop, reloading when the shop changes. */
export function usePosSettings(shopId) {
    const [settings, setSettings] = useState(defaultPosSettings);

    useEffect(() => {
        let active = true;
        fetchPosSettings(shopId).then((loaded) => {
            if (active) setSettings(loaded);
        });
        return () => {
            active = false;
        };
    }, [shopId]);

    return settings;
}

const size = (value) => Math.max(Number(value), 1).toFixed(1);

/**
 * Print CSS driven by the settings. The other sizes are derived from the base font size
 * so one number scales the whole receipt.
 */
export function receiptTypography(settings) {
    const base = Number(settings.font_size);

    return {
        page: `@page{size:${Number(settings.invoice_width_mm)}mm auto;margin:0}`,
        body: `padding:0 ${Number(settings.padding_right_mm)}mm 0 ${Number(settings.padding_left_mm)}mm;font-size:${size(base)}px;font-weight:${Number(settings.font_weight)};line-height:${Number(settings.line_height)};letter-spacing:${Number(settings.letter_spacing)}px`,
        printBody: `padding:0 ${Number(settings.padding_right_mm)}mm 0 ${Number(settings.padding_left_mm)}mm`,
        title: `${size(base + 1.5)}px`,
        grand: `${size(base + 1)}px`,
        small: `${size(base - 1)}px`,
        base: `${size(base)}px`,
    };
}
