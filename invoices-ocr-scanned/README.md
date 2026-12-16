# Scanned Invoices OCR Dataset with Ground Truth

> **Made with [GenerateRealData](https://www.generaterealdata.com?ref=github).** GenerateRealData makes realistic synthetic data of every kind for testing, demos and AI: SQL databases with many linked tables, NoSQL collections, knowledge graphs, time series, PDF and Word documents, and AI-written text. Describe what you need in plain English, or upload your SQL schema or a sample of your data, and get a dataset like this one in minutes. IDs match across tables, totals add up, and your business rules hold on every row. It has one of the largest libraries of built-in generators of any test data generator. **Start free at [www.generaterealdata.com](https://www.generaterealdata.com?ref=github)**, no card needed, or write to support@generaterealdata.com.

**Full dataset (all 1,000 invoices, 480 MB) on Kaggle:** https://www.kaggle.com/datasets/generaterealdata/scanned-invoices-ocr-ground-truth. This folder holds 10 sample invoices, the visuals and the generation settings.

**1,000 invoices, each in two versions:** a **scanned** version (a page image with tilt, blur, folds, scanner lines, shadows and JPEG noise, no text layer) and a **clean** twin (the same invoice as a digital PDF with real text). Both versions carry identical values. Every value printed on every page comes with its **true text and its box coordinates**, and every invoice comes with its full answer record: header fields, line items and totals. Use it to test OCR, invoice field extraction (key information extraction), table extraction and document AI pipelines, and to measure exactly how much scan damage costs your model, because the clean twin gives you the same invoice without the damage.

![A scanned invoice and its clean twin with field boxes](https://raw.githubusercontent.com/generaterealdata/synthetic-datasets/main/invoices-ocr-scanned/visuals/twins_with_boxes.png)

## What is inside

| Path | Files | What it holds |
|---|---:|---|
| `scanned/pdf/` | 1,000 | Scanned PDFs, one per invoice (image only, no text layer) |
| `scanned/images/` | 1,005 | The page image inside each scanned PDF, taken out byte for byte: 1700 x 2200 px at 200 dpi (854 JPG, 151 PNG for black & white pages) |
| `scanned/boxes.jsonl` | 1 | Where every value sits on the scanned page: turned corners (`quad_px`) and upright box (`box_px`) in image pixels, plus PDF points |
| `scanned/page_transforms.jsonl` | 1 | Per page: rotation, scale, shift, the scan effect levels, and where each fold, scanner line and shadow fell |
| `clean/pdf/` | 1,000 | Clean digital PDFs of the same invoices (real text layer) |
| `clean/images/` | 1,005 | Each clean page rendered at the same 200 dpi (PNG, 1700 x 2200 px) |
| `clean/boxes.jsonl` | 1 | Where every value is printed on the clean page, in PDF points |
| `answers.jsonl` | 1 | The true value of every field and every line item, one JSON object per invoice |
| `documents.csv` | 1 | The same header fields, one row per invoice (30 columns, including `layout_style`) |
| `items.csv` | 1 | The line items, one row each (3,560 rows, 1 to 10 per invoice) |
| `fields.json` | 1 | Every field: its key in the answers, its label on the page, and whether AI wrote it (never, here) |
| `README_scanned.txt`, `README_clean.txt` | 2 | The notes shipped with each generated set |
| `visuals/` | 2 | The two pictures on this page |

Five invoices with long item lists run to two pages, so each set has 1,005 page images: a two-page invoice's images are named `INV-xxxxxx_p1` and `INV-xxxxxx_p2`. Everything else is named by `document_id` (`INV-024017` to `INV-025016`).

## The ground truth

- **Answers:** `answers.jsonl` holds the invoice number, issue and due dates, PO number, payment terms, seller and customer names, addresses, emails, phones, tax ID, customer account, subtotal, discount, tax rate, tax, total, amount paid, balance due, status, bank name, routing and account numbers, the note, the layout style, and the `items` list (description, quantity, unit, unit price, amount).
- **The numbers add up on every invoice.** Line amounts equal quantity x unit price (3,560 of 3,560 lines), the subtotal equals the sum of the lines, total = subtotal - discount + tax, and balance due = total - amount paid (1,000 of 1,000 invoices for each check). That makes arithmetic a free consistency check for an extraction model.
- **Boxes:** 25,601 field boxes and 17,800 line-item cell boxes per set. They come from the exact text of the PDF that was made, not from OCR. Each box has the text as printed (for example `Jun 13, 2026` and `$13,043.02`; the answers hold `2026-06-13` and `13043.02`), a `match` note saying how its place was told apart (unique 17,005, label 1,659, repeated 5,288, elimination 1,040, ambiguous 609), and `also` for values printed in more than one place. Item cells carry their `row` (from 0, as in the answers) and `column`.

### Using the boxes

- **Scanned pages:** use `box_px` (upright box) or `quad_px` (the four turned corners, clockwise from top-left) directly on the image in `scanned/images/`. `box_1000` gives the box per thousand of the page width and height, the format LayoutLM-style models expect.
- **Clean pages:** boxes are in PDF points (1/72 inch) from the top-left corner. Multiply by 200/72 to get pixels on the images in `clean/images/`.
- **Wrapped values** (an address on two lines) also have `parts` (one box per line); scanned ones have `part_quads`.
- **Damage:** on scanned pages, `damaged_by` names what the scanner put over a value (`fold` on 834 boxes, `scanner_line` on 1,111), so you can score damaged and undamaged text separately.
- **Not printed:** `not_found` lists fields an invoice does not print: the currency (USD, shown only by the `$` sign) on every invoice, the discount on 425 and the amount paid on 392 (a zero line is left off). A blank `po_number` (582 invoices) is simply not on the page. A zero value that is not printed in its own line but equals another printed `$0.00` is boxed there and marked `ambiguous`.

## Scan effects

Each scanned page got its own random mix of effects, recorded in `page_transforms.jsonl`, so you can group your scores by any of them. Rotation ranges from -2.09 to +2.05 degrees (median 0.63 either way).

| Effect | Pages per level (1,005 pages) |
|---|---|
| Tilt (rotation) | off 42, light 563, medium 363, strong 37 |
| Blur | off 202, light 554, medium 195, strong 54 |
| Folds / creases | off 485, light 261, medium 204, strong 55 |
| Scanner lines | off 611, light 253, medium 111, strong 30 |
| Edge shadow | off 492, light 309, medium 149, strong 55 |
| Scan quality (JPEG) | high 523, medium 409, low 73 |
| Paper tone | white 445, cream 403, grey 157 |
| Colour mode | colour 435, grey 419, black & white 151 |

`page_transforms.jsonl` also records 740 folds, 498 scanner lines and 568 edge shadows by position. A scan changes how a page looks, never a value: the answers are the same for both versions.

## 8 layout styles

The invoices are spread evenly over 8 layout styles (125 each): Standard, Ledger, Banner, Modern, Classic serif, Corporate, Minimal and Formal, so a model cannot learn one fixed template. The style of each invoice is in `layout_style`.

![The 8 layout styles](https://raw.githubusercontent.com/generaterealdata/synthetic-datasets/main/invoices-ocr-scanned/visuals/eight_layouts.png)

## What you can do with it

- **Benchmark OCR engines** (Tesseract, EasyOCR, PaddleOCR, docTR, cloud OCR) on the scans, and read the same invoices from the clean images to see how much of the error the scan damage causes.
- **Train or test invoice field extraction:** LayoutLM, Donut, or a vision language model prompt that returns JSON, scored field by field against `answers.jsonl`.
- **Line-item table extraction:** every cell has a box, a row and a column.
- **Robustness studies:** group accuracy by blur, tilt, scan quality, colour mode or folds, or by layout style.
- **Digital PDF parsing:** the clean PDFs have a real text layer, so pdfplumber or PyMuPDF output can be scored too.
- **Preprocessing:** test deskewing, denoising and binarisation, since you know each page's exact rotation.

Two starter notebooks come with the dataset: a page-level OCR comparison of scans and clean twins with Tesseract, and a field reader that crops each box, reads it and checks the result against the answers.

## Good to know

- **Dates and money are printed in display form:** dates like `Jun 13, 2026`, amounts like `$1,234.56` and discounts as `-$627.98`. Convert them before comparing with `answers.jsonl`; the box `text` shows exactly what is printed.
- **A small notice is printed on every page:** `SYNTHETIC SAMPLE - NOT A REAL INVOICE`, in the top and bottom margins, outside the content. Ignore it when scoring, or use it as a test of whether your pipeline reads the margins.
- **All invoices are in US dollars and US formats** (addresses, phone numbers, EINs, routing numbers), issued between 2025-01-01 and 2026-10-30.
- **Sizes:** the full download is about 480 MB. If you only need images, skip the two `pdf/` folders.

## How it was made

Fully synthetic: generated with the [GenerateRealData PDF and Word document generator](https://www.generaterealdata.com/synthetic-document-generator/?ref=github) using its ready-made Invoice design, 8 layout styles and the random scan option, in two runs with the same seed (`20261216`): one with scans and one without, which is why the twins match value for value (checked: the answers, documents, items and fields files are byte-identical between the runs). No value was written by AI, and nothing was edited by hand. The box files were computed by the generator's own box finder from each invoice's PDF text layer and, for the scans, the recorded page transforms. The scanned page images were taken out of the scanned PDFs as stored, and the clean page images were rendered from the clean PDFs at 200 dpi. The companies, people, addresses, banks and account numbers are invented; never present these invoices as real records.

## Licence

[CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Use it for anything, including commercial work; please credit "Scanned Invoices OCR Dataset with Ground Truth, GenerateRealData" with a link to https://www.generaterealdata.com.
