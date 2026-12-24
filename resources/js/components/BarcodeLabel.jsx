import JsBarcode from "jsbarcode";
import { useEffect, useRef } from "react";

export const BARCODE_FORMAT = "CODE128";

const DEFAULT_BARCODE = { width: 2, height: 50, fontSize: 22, textMargin: 3 };
const PX_PER_MM = 3.7795;

/**
 * `fit` is set for small label stock where each label is a whole page: it fixes the label to the
 * page height and shrinks the barcode and text so nothing spills onto a second page.
 * `fit = { widthMm, heightMm, barcode: { width, height, fontSize, fillHeight } }`
 * With `fillHeight` (tall, narrow labels) the bars are stretched so the barcode fills the label height
 * instead of leaving blank space above and below it.
 * `widthPercent` (below 100) makes the barcode narrower than the label.
 */
export default function BarcodeLabel({
    product,
    showName,
    showPrice,
    fit = null,
    widthPercent = 100,
}) {
    const svgRef = useRef(null);
    const barcode = { ...DEFAULT_BARCODE, ...(fit?.barcode ?? {}) };

    useEffect(() => {
        const svg = svgRef.current;
        if (!svg) return;

        const draw = (options) =>
            JsBarcode(svg, product.sku, {
                format: BARCODE_FORMAT,
                width: barcode.width,
                height: barcode.height,
                fontSize: barcode.fontSize,
                fontOptions: "bold",
                textMargin: barcode.textMargin,
                margin: 0,
                displayValue: true,
                ...options,
            });

        try {
            draw({});

            if (fit?.barcode?.fillHeight) {
                // The drawing is shrunk to the label width, so size the bars for that scale: stretch them to
                // use the label height and keep the code text readable after shrinking.
                const naturalWidth = parseFloat(svg.getAttribute("width")) || 1;
                const availableWidth =
                    ((fit.widthMm * PX_PER_MM - 8) * widthPercent) / 100;
                const scale =
                    widthPercent < 100
                        ? availableWidth / naturalWidth
                        : Math.min(1, availableWidth / naturalWidth);
                const reserved = 6 + (showName ? 12 : 0) + (showPrice ? 11 : 0);
                const fontSize = Math.min(
                    10 / scale,
                    naturalWidth / (product.sku.length * 0.65),
                );
                const barHeight = Math.max(
                    (fit.heightMm * PX_PER_MM - reserved - 2) / scale -
                        fontSize -
                        barcode.textMargin,
                    20,
                );

                draw({
                    height: Math.floor(barHeight),
                    fontSize: Math.floor(fontSize),
                });
            }
        } catch {
            // Unencodable value: leave the SVG empty rather than crash the page.
        }
    }, [
        product.sku,
        showName,
        showPrice,
        fit?.widthMm,
        fit?.heightMm,
        fit?.barcode?.fillHeight,
        widthPercent,
        barcode.width,
        barcode.height,
        barcode.fontSize,
        barcode.textMargin,
    ]);

    return (
        <div
            className={`barcode-label flex flex-col items-center justify-center overflow-hidden border border-dashed border-slate-400 bg-white text-center text-black ${fit ? "barcode-label--fit px-1 py-0.5" : "px-2 py-2"}`}
            style={fit ? { height: `${fit.heightMm}mm` } : undefined}
        >
            {showName && (
                <div
                    className={`w-full break-words font-bold leading-tight text-black ${fit ? "line-clamp-1 text-[9px]" : "mb-0.5 line-clamp-2 text-[13px]"}`}
                >
                    {product.name}
                </div>
            )}
            <svg
                ref={svgRef}
                className="h-auto"
                style={
                    widthPercent < 100
                        ? { width: `${widthPercent}%` }
                        : { maxWidth: "100%" }
                }
            />
            {showPrice && (
                <div
                    className={`font-bold leading-tight text-black ${fit ? "text-[8px]" : "mt-1 text-[11px]"}`}
                >
                    {Number(product.price ?? 0).toFixed(2)} Tk
                </div>
            )}
        </div>
    );
}
