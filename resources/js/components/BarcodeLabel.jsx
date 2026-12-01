import JsBarcode from 'jsbarcode';
import { useEffect, useRef } from 'react';

export const BARCODE_FORMAT = 'CODE128';

export default function BarcodeLabel({ product, showName, showPrice }) {
    const svgRef = useRef(null);

    useEffect(() => {
        if (!svgRef.current) return;
        try {
            JsBarcode(svgRef.current, product.sku, {
                format: BARCODE_FORMAT,
                width: 2,
                height: 50,
                fontSize: 14,
                fontOptions: 'bold',
                textMargin: 2,
                margin: 0,
                displayValue: true,
            });
        } catch {
            // Unencodable value: leave the SVG empty rather than crash the page.
        }
    }, [product.sku]);

    return (
        <div className="barcode-label flex flex-col items-center justify-center overflow-hidden border border-dashed border-slate-400 bg-white px-2 py-2 text-center text-black">
            {showName && <div className="mb-1 line-clamp-2 w-full break-words text-[13px] font-bold leading-tight text-black">{product.name}</div>}
            <svg ref={svgRef} className="max-w-full" />
            {showPrice && <div className="mt-1 text-[15px] font-extrabold leading-tight text-black">{Number(product.price ?? 0).toFixed(2)} Tk</div>}
        </div>
    );
}
