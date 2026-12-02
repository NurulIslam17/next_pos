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
 * Loads the shared invoice print layout, falling back to the defaults when the request fails
 * so a receipt can always be printed.
 */
export function usePosSettings() {
    const [settings, setSettings] = useState(defaultPosSettings);

    useEffect(() => {
        let active = true;
        api('/pos-settings')
            .then((response) => {
                if (active) setSettings({ ...defaultPosSettings, ...response.data });
            })
            .catch(() => {});
        return () => {
            active = false;
        };
    }, []);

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
