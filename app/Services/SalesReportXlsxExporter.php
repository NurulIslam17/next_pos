<?php

namespace App\Services;

use App\Models\Sale;
use App\Models\SaleItem;
use Illuminate\Support\Carbon;
use Illuminate\Support\Collection;

class SalesReportXlsxExporter
{
    public function export(Collection $sales, array $filters): string
    {
        $rows = [];
        $merges = [];

        $rows[] = ['Detailed Sale Report'];
        $merges[] = 'A1:O1';
        $rows[] = ['Date: '.$this->salesDateRange($sales, $filters)];
        $merges[] = 'A2:O2';
        $rows[] = ['User: All'];
        $merges[] = 'A3:O3';
        $rows[] = [''];
        $rows[] = ['Sale Report:'];
        $merges[] = 'A5:O5';

        // Header rows (6,7,8)
        $rows[] = ['SN', 'Date', 'Invoice No', 'Customer', 'Item Details', '', '', '', '', '', '', 'Subtotal', 'Discount', 'VAT', 'G.Total'];
        $rows[] = ['', '', '', '', 'Code', 'Name', 'Purchase Price', 'Selling Price', 'Discount', 'Qty', 'VAT', '', '', '', ''];
        $rows[] = ['', '', '', '', '', '(Serial)', '', '', '', '', '', '', '', '', ''];

        $merges[] = 'A6:A8';
        $merges[] = 'B6:B8';
        $merges[] = 'C6:C8';
        $merges[] = 'D6:D8';
        $merges[] = 'E6:K6';
        $merges[] = 'L6:L8';
        $merges[] = 'M6:M8';
        $merges[] = 'N6:N8';
        $merges[] = 'O6:O8';

        $serial = 1;
        $rowNum = 9; // 1-based excel row for next data row

        foreach ($sales as $sale) {
            $items = $sale->relationLoaded('items') ? $sale->items : collect();
            if ($items->isEmpty()) {
                $items = collect([null]);
            }

            $startRow = $rowNum;
            foreach ($items as $index => $item) {
                $isFirst = $index === 0;
                $rows[] = [
                    $isFirst ? $serial : '',
                    $isFirst ? $this->saleDate($sale) : '',
                    $isFirst ? $sale->sale_no : '',
                    $isFirst ? ($sale->customer?->name ?? 'Walk-in Customer') : '',
                    $item?->product_sku ?? '',
                    $item?->product_name ?? '',
                    $item ? $this->num($item->product?->cost_price ?? 0) : '',
                    $item ? $this->num($item->unit_price) : '',
                    $item ? $this->num($item->discount) : '',
                    $item?->quantity ?? '',
                    $item ? $this->num($this->itemVat($item)) : '',
                    $isFirst ? $this->num($sale->subtotal) : '',
                    $isFirst ? $this->num($sale->discount) : '',
                    $isFirst ? $this->num($sale->vat) : '',
                    $isFirst ? $this->num($sale->total) : '',
                ];
                $rowNum++;
            }
            $endRow = $rowNum - 1;
            if ($endRow > $startRow) {
                foreach (['A', 'B', 'C', 'D', 'L', 'M', 'N', 'O'] as $col) {
                    $merges[] = $col.$startRow.':'.$col.$endRow;
                }
            }
            $serial++;
        }

        $lastDataRow = max(8, $rowNum - 1);
        $totalRowNum = $rowNum;
        $rows[] = ['', '', '', '', '', 'Total', $this->sumFormula('G', 9, $lastDataRow), $this->sumFormula('H', 9, $lastDataRow), $this->sumFormula('I', 9, $lastDataRow), $this->sumFormula('J', 9, $lastDataRow), $this->sumFormula('K', 9, $lastDataRow), $this->sumFormula('L', 9, $lastDataRow), $this->sumFormula('M', 9, $lastDataRow), $this->sumFormula('N', 9, $lastDataRow), $this->sumFormula('O', 9, $lastDataRow)];
        $merges[] = 'A'.$totalRowNum.':E'.$totalRowNum;

        return $this->buildXlsx($rows, $merges);
    }

    private function sumFormula(string $col, int $from, int $to): string
    {
        if ($to < $from) {
            return '=0';
        }

        return '=SUM('.$col.$from.':'.$col.$to.')';
    }

    private function buildXlsx(array $rows, array $merges): string
    {
        $tmp = tempnam(sys_get_temp_dir(), 'xlsx_');
        $zip = new \ZipArchive;
        $zip->open($tmp, \ZipArchive::CREATE | \ZipArchive::OVERWRITE);

        $zip->addFromString('[Content_Types].xml', $this->contentTypes());
        $zip->addFromString('_rels/.rels', $this->rels());
        $zip->addFromString('xl/workbook.xml', $this->workbook());
        $zip->addFromString('xl/_rels/workbook.xml.rels', $this->workbookRels());
        $zip->addFromString('xl/styles.xml', $this->styles());
        $zip->addFromString('xl/worksheets/sheet1.xml', $this->sheetXml($rows, $merges));

        $zip->close();
        $content = file_get_contents($tmp) ?: '';
        @unlink($tmp);

        return $content;
    }

    private function sheetXml(array $rows, array $merges): string
    {
        $xml = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>';
        $xml .= '<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">';
        $xml .= '<sheetViews><sheetView workbookViewId="0"><pane ySplit="8" topLeftCell="A9" activePane="bottomLeft" state="frozen"/></sheetView></sheetViews>';
        $xml .= '<sheetFormatPr defaultRowHeight="18"/>';
        $xml .= '<cols>';
        $widths = [6, 18, 12, 20, 12, 24, 12, 12, 10, 8, 10, 12, 10, 10, 12];
        foreach ($widths as $i => $w) {
            $col = $i + 1;
            $xml .= '<col min="'.$col.'" max="'.$col.'" width="'.$w.'" customWidth="1"/>';
        }
        $xml .= '</cols>';
        $xml .= '<sheetData>';

        $totalRows = count($rows);
        foreach ($rows as $rIdx => $row) {
            $rowNum = $rIdx + 1;
            $xml .= '<row r="'.$rowNum.'">';
            foreach (array_values($row) as $cIdx => $value) {
                if ($value === '' || $value === null) {
                    continue;
                }
                $cellRef = $this->colLetter($cIdx).$rowNum;
                $style = $this->styleFor($rowNum, $cIdx, $value, $totalRows);
                $xml .= $this->cellXml($cellRef, $value, $style);
            }
            $xml .= '</row>';
        }

        $xml .= '</sheetData>';

        if ($merges !== []) {
            $xml .= '<mergeCells count="'.count($merges).'">';
            foreach ($merges as $m) {
                $xml .= '<mergeCell ref="'.$m.'"/>';
            }
            $xml .= '</mergeCells>';
        }

        $xml .= '</worksheet>';

        return $xml;
    }

    private function styleFor(int $rowNum, int $colIdx, mixed $value, int $totalRows): int
    {
        // Styles: 0=default,1=title,2=meta,3=section,4=header,5=headerCenter,6=number,7=totalLabel,8=totalNumber,9=totalFormula
        if ($rowNum === 1) {
            return 1;
        }
        if ($rowNum >= 2 && $rowNum <= 4) {
            return 2;
        }
        if ($rowNum === 5) {
            return 3;
        }
        if ($rowNum >= 6 && $rowNum <= 8) {
            return 4;
        }
        if ($rowNum === $totalRows) {
            if (is_string($value) && str_starts_with($value, '=')) {
                return 9;
            }

            return $colIdx === 5 ? 7 : 8;
        }
        if (is_int($value) || is_float($value)) {
            return 6;
        }
        if (is_string($value) && preg_match('/^-?\d+(\.\d+)?$/', $value)) {
            return 6;
        }

        return 0;
    }

    private function cellXml(string $ref, mixed $value, int $style): string
    {
        $s = ' s="'.$style.'"';
        if (is_string($value) && str_starts_with($value, '=')) {
            return '<c r="'.$ref.'"'.$s.'><f>'.htmlspecialchars(substr($value, 1), ENT_XML1).'</f></c>';
        }
        if (is_int($value) || is_float($value) || (is_string($value) && preg_match('/^-?\d+(\.\d+)?$/', $value))) {
            return '<c r="'.$ref.'"'.$s.'><v>'.$value.'</v></c>';
        }
        $escaped = htmlspecialchars((string) $value, ENT_XML1 | ENT_QUOTES, 'UTF-8');

        return '<c r="'.$ref.'"'.$s.' t="inlineStr"><is><t xml:space="preserve">'.$escaped.'</t></is></c>';
    }

    private function colLetter(int $index): string
    {
        $letter = '';
        $index++;
        while ($index > 0) {
            $mod = ($index - 1) % 26;
            $letter = chr(65 + $mod).$letter;
            $index = intdiv($index - 1, 26);
        }

        return $letter;
    }

    private function contentTypes(): string
    {
        return '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            .'<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
            .'<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
            .'<Default Extension="xml" ContentType="application/xml"/>'
            .'<Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>'
            .'<Override PartName="/xl/worksheets/sheet1.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>'
            .'<Override PartName="/xl/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml"/>'
            .'</Types>';
    }

    private function rels(): string
    {
        return '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            .'<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
            .'<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/>'
            .'</Relationships>';
    }

    private function workbook(): string
    {
        return '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            .'<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">'
            .'<sheets><sheet name="Sales Report" sheetId="1" r:id="rId1"/></sheets>'
            .'</workbook>';
    }

    private function workbookRels(): string
    {
        return '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            .'<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
            .'<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet1.xml"/>'
            .'<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/>'
            .'</Relationships>';
    }

    private function styles(): string
    {
        return '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
            .'<styleSheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">'
            .'<numFmts count="2">'
            .'<numFmt numFmtId="164" formatCode="#,##0.00"/>'
            .'<numFmt numFmtId="165" formatCode="#,##0"/>'
            .'</numFmts>'
            .'<fonts count="5">'
            .'<font><sz val="11"/><name val="Calibri"/></font>'
            .'<font><b/><sz val="14"/><name val="Calibri"/></font>'
            .'<font><b/><sz val="11"/><name val="Calibri"/></font>'
            .'<font><sz val="11"/><name val="Calibri"/></font>'
            .'<font><b/><sz val="11"/><name val="Calibri"/></font>'
            .'</fonts>'
            .'<fills count="4">'
            .'<fill><patternFill patternType="none"/></fill>'
            .'<fill><patternFill patternType="gray125"/></fill>'
            .'<fill><patternFill patternType="solid"><fgColor rgb="FFD9E2F3"/><bgColor indexed="64"/></patternFill></fill>'
            .'<fill><patternFill patternType="solid"><fgColor rgb="FFF2F2F2"/><bgColor indexed="64"/></patternFill></fill>'
            .'</fills>'
            .'<borders count="2">'
            .'<border><left/><right/><top/><bottom/><diagonal/></border>'
            .'<border><left style="thin"/><right style="thin"/><top style="thin"/><bottom style="thin"/><diagonal/></border>'
            .'</borders>'
            .'<cellStyleXfs count="1"><xf numFmtId="0" fontId="0" fillId="0" borderId="0"/></cellStyleXfs>'
            .'<cellXfs count="10">'
            .'<xf numFmtId="0" fontId="0" fillId="0" borderId="1" xfId="0" applyBorder="1"/>'
            .'<xf numFmtId="0" fontId="1" fillId="0" borderId="0" xfId="0" applyFont="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>'
            .'<xf numFmtId="0" fontId="0" fillId="0" borderId="0" xfId="0" applyFont="1"/>'
            .'<xf numFmtId="0" fontId="2" fillId="0" borderId="0" xfId="0" applyFont="1"/>'
            .'<xf numFmtId="0" fontId="2" fillId="2" borderId="1" xfId="0" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center" vertical="center" wrapText="1"/></xf>'
            .'<xf numFmtId="0" fontId="2" fillId="2" borderId="1" xfId="0" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="center" vertical="center"/></xf>'
            .'<xf numFmtId="164" fontId="0" fillId="0" borderId="1" xfId="0" applyNumberFormat="1" applyBorder="1" applyAlignment="1"><alignment vertical="top"/></xf>'
            .'<xf numFmtId="0" fontId="4" fillId="3" borderId="1" xfId="0" applyFont="1" applyFill="1" applyBorder="1" applyAlignment="1"><alignment horizontal="right" vertical="center"/></xf>'
            .'<xf numFmtId="164" fontId="4" fillId="3" borderId="1" xfId="0" applyNumberFormat="1" applyFont="1" applyFill="1" applyBorder="1"/>'
            .'<xf numFmtId="164" fontId="4" fillId="3" borderId="1" xfId="0" applyNumberFormat="1" applyFont="1" applyFill="1" applyBorder="1"/>'
            .'</cellXfs>'
            .'</styleSheet>';
    }

    private function salesDateRange(Collection $sales, array $filters): string
    {
        $earliestTimestamp = $sales->min(fn (Sale $sale): ?int => $sale->sale_date?->timestamp);
        $latestTimestamp = $sales->max(fn (Sale $sale): ?int => $sale->sale_date?->timestamp);

        $from = isset($filters['date_from'])
            ? Carbon::parse($filters['date_from'])->startOfDay()
            : ($earliestTimestamp ? Carbon::createFromTimestamp($earliestTimestamp)->startOfDay() : now()->startOfYear());

        $to = isset($filters['date_to'])
            ? Carbon::parse($filters['date_to'])->endOfDay()
            : ($latestTimestamp ? Carbon::createFromTimestamp($latestTimestamp)->endOfDay() : now()->endOfDay());

        return $from->format('Y/m/d h:i A').' - '.$to->format('d/m/Y h:i A');
    }

    private function saleDate(Sale $sale): string
    {
        $timestamp = $sale->created_at ?? $sale->sale_date;

        return $timestamp?->format('d/m/Y h:i:A') ?? '';
    }

    private function itemVat(SaleItem $item): float
    {
        return round((float) $item->line_total * (float) $item->vat_rate / 100, 2);
    }

    private function num(mixed $value): float|int
    {
        $n = (float) $value;
        if (fmod($n, 1.0) === 0.0) {
            return (int) $n;
        }

        return round($n, 2);
    }
}
