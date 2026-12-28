# Breno Cesar Baiardi: resume

Live at https://brenobaiardi.github.io

A resume site in English and Portuguese, in plain HTML, CSS and JavaScript, with no build step. The only external files are the two language flags, loaded from [flag-icons](https://github.com/lipis/flag-icons) 7.10.0 through the jsDelivr CDN.

- `index.html`: English content
- `pt/index.html`: Portuguese content
- `styles.css`: layout, light and dark themes, and A4 print styles, shared by both pages
- `script.js`: theme switch, shared by both pages
- `build-pdf.ps1`: regenerates both PDFs from the pages (Windows, Microsoft Edge)

Open `index.html` in a browser to view it. When changing the content, update both languages, then regenerate the PDFs:

```powershell
powershell -ExecutionPolicy Bypass -File .\build-pdf.ps1
```
