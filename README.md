# PDF Signer

PDF Signer is a browser-based tool for signing, stamping and filling in PDF documents. All processing takes place in the browser on your own computer. Documents, signatures and stamps are never uploaded to a server.

The tool finds the places in a document that ask for a signature, removes the background from a photographed signature, places each signature on the correct line, adds the date beside it, and saves the result as a new PDF.

![A signed example form](docs/signed-example.png)

## Features

### Finding where to sign

When a PDF is opened, the tool reads its text and drawings and marks every place that asks for a signature with a blue "Sign here" box. It recognizes:

- signature fields in fillable PDF forms;
- labels such as "Signature:", "Sign here", "Signed", "Authorized Signatory" and "Witness Signature";
- the writing space that belongs to each label, whether it is a row of underscores, a drawn line beside the label, or a line printed above it.

Fields such as "Date", "Printed Name" and "Name of Signatory" are not treated as signature places. Each detected place appears in a list, where it can be unchecked to leave it blank.

### Signatures and initials

Signatures and initials can be created in three ways:

- **Upload** a photo or scan. The paper background is removed automatically. The method estimates the local brightness of the paper, so shadows and uneven lighting are handled. A strength control adjusts the result, and the ink can be kept in its original color or changed to black, blue or red.
- **Draw** with a mouse, pen or finger, in black or blue, at an adjustable thickness.
- **Type** a name or initials in one of six handwriting fonts.

### Several signers

Any number of signatures, initials, stamps and seals can be kept in a library, which is saved in the browser for later visits. For each signature place, a different item can be chosen, for example the applicant's signature on one line and the manager's on another. "Sign all checked places" then signs every place at once.

### Stamps and seals

Three kinds of stamp can be generated:

| Rubber stamp | Office seal | Certificate seal |
| --- | --- | --- |
| ![Rubber stamp](docs/rubber-stamp.png) | ![Office seal](docs/office-seal.png) | ![Certificate seal](docs/certificate-seal.png) |
| Rectangular stamp with main text, an optional second line and today's date. | Round seal with the organization name around the top, optional text around the bottom, and center text. | Embossed foil seal with a serrated edge, text on two arcs, center text and optional ribbons, in red, gold, blue or green. |

Rubber stamps and office seals have an ink wear setting that adds uneven ink density, small gaps and speckles, so that they resemble a hand-applied stamp. Every stamp can be tilted. A photograph of an existing stamp can also be uploaded: its background is removed and its ink color is kept.

### Automatic date

When a signature is placed, today's date is written on the matching "Date" line beside or below it. If the document has no date line near the signature, the date is placed under the signature. The text is reduced in size when the line is short. Five formats are available: December 14, 2026; 14/12/2026; 12/14/2026; 2026-12-14; and 14 December 2026.

### Form filling

- **Fillable PDF forms:** text fields, checkboxes, radio buttons and drop-down lists become editable boxes on the page. The values are written into the PDF's own form fields, so the result remains a valid form. An option locks (flattens) the fields after saving.
- **Printed forms without fillable fields:** "Text", "Today's date" and "X mark" can be dragged onto any position on the page. Added text can be edited by double-clicking it.

### Placing and adjusting

- Drag an item from the library onto the page. Dropping it on or near a blue box fits it to that line, and dropping it elsewhere places it at that point.
- Click a blue box to sign it with the item selected for that place.
- Drag a placed item to move it, use the corner handle to resize it, and press Delete or the remove button to delete it. Removing a signature also removes the date that was added with it.
- Rotated pages are supported. The saved PDF matches the on-screen preview.

## Getting started

Requirements: Python 3.7 or later, and a current version of Chrome, Edge or Firefox.

On Windows, double-click `start.bat`. On other systems, run:

```bash
python serve.py
```

The tool opens at <http://127.0.0.1:8765/>. The server accepts connections from this computer only. Close the console window to stop it.

Opening `index.html` directly from disk does not work, because browsers do not allow the PDF library to load from a local file.

## How to use it

1. Choose a PDF. Signature places are marked with blue boxes.
2. Add signatures, initials, stamps or seals to the library.
3. Drag them onto the page, or choose an item for each place and click "Sign all checked places".
4. Fill in any form fields.
5. Click "Download signed PDF".

## Project structure

| Path | Purpose |
| --- | --- |
| `index.html` | The complete application: interface, detection, image processing, stamp drawing and PDF writing. |
| `serve.py` | Small local web server bound to 127.0.0.1. |
| `start.bat` | Starts the server and opens the browser on Windows. |
| `vendor/` | Bundled copies of pdf.js, pdf-lib and the handwriting fonts, so the tool works offline. |
| `docs/` | Images used in this README. |

## Limitations

- Signatures and seals are added as images. They are not cryptographic digital signatures and do not include a certificate or an audit trail.
- Scanned PDFs without a text layer contain no labels to detect. Items can still be placed by dragging.
- Text added to the page and to form fields supports Western European characters only.
- Drag and drop from the library requires a mouse. On touch screens, select an item and tap a blue box.
- Password-protected PDFs may not save correctly.

Create only stamps and seals that you are authorized to use.

## Third-party components

- [pdf.js](https://github.com/mozilla/pdf.js) 4.10.38, Apache License 2.0, for rendering and text extraction.
- [pdf-lib](https://github.com/Hopding/pdf-lib) 1.17.1, MIT License, for writing the signed PDF and filling forms.
- Fonts from Google Fonts: Great Vibes, Dancing Script, Allura, Sacramento and Mrs Saint Delafield (SIL Open Font License 1.1), and Homemade Apple (Apache License 2.0).
