# Deck techniques and traps

Mechanics that worked, and traps that cost a rebuild. The `pptx` skill covers the libraries in general; this file is what is specific to building on a company template and checking the result.

## Building on the reference deck (python-pptx)

- **Run python-pptx without touching the project environment:** `uv run --with python-pptx --with pillow --with lxml python build.py <reference.pptx> <out.pptx>`.
- **Drop the reference's slides, keep its layouts.** Remove each `sldId` from `prs.slides._sldIdLst` and drop its relationship; unreachable slide parts are not saved.
- **Check which master a layout belongs to.** A template can have the same layout name on a dark master and a light one. Building content slides on the dark one hid every navy title. Look the layout up on the master you mean.
- **Set a placeholder's position all at once.** Setting only `width` on an inherited title placeholder writes a transform with left and top at zero, and the title jumps to the corner. Set `left`, `top`, `width` and `height` together.
- **Remove the template's PowerPoint sections and write your own.** They live in `p:extLst` of `ppt/presentation.xml` as a `p14:sectionLst`; each section lists slide ids. A deck that keeps the template's list shows the template's section names.
- **Tables grow with their text.** Row heights are minimums; PowerPoint grows rows to fit, so leave room below a table or the next element overlaps it.
- **Keep numbers with their units.** Put a non-breaking space between a number and its unit (`12\u00a0MWt`) so a line never ends on the number.
- **Hyperlinks** go on a run: `run.hyperlink.address = url`.
- **Animated GIFs** insert like any picture and play in slideshow mode. Draw them at slide size too.
- **Validate the file** with the `pptx` skill's `scripts/office/validate.py` after each build.

## Figures for slides

- **Draw each figure at its placed size in inches.** A figure made for a page and shrunk onto a slide ends up with 6–7 pt text. Resizing old figures by patching their code produced cramped, overlapping layouts; redrawing them with short labels was faster in the end.
- **Use `layout="constrained"`, short panel titles, one legend per figure, and put a legend outside the axes when it would cover data.**
- **Keep one colour per series across the deck** (the same colour for the 12 h window everywhere).
- **Leave the source and how-to-read text out of the image**; it goes on the slide or in the notes.

## Rendering and looking

- **Render with PowerPoint itself.** From WSL, PowerPoint's COM interface exports each slide; `scripts/export_slides.ps1` does it:
  `powershell.exe -NoProfile -ExecutionPolicy Bypass -File 'C:\...\export_slides.ps1' -src 'C:\...\deck.pptx' -out 'C:\...\outdir'`
  Copy the deck to a Windows path first (for example under `%TEMP%`). The first export creates `s1.png` … `sN.png`.
- **Look at contact sheets of four slides at a time**, then at any slide that needs a closer look. Compare slides of the same kind with each other, not only each with itself.
- **Re-render after every round of fixes.** Fixes moved titles, overflowed captions and pushed tables into text more than once.
