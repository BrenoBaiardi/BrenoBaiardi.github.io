# Breno Cesar Baiardi: resume

A one-page resume site in plain HTML, CSS and JavaScript, with no dependencies or build step.

- `index.html`: content
- `styles.css`: layout, light and dark themes, and A4 print styles
- `script.js`: theme switch
- `build-pdf.ps1`: regenerates `Breno-Baiardi-Resume.pdf` from the page (Windows, Microsoft Edge)

Open `index.html` in a browser to view it. After changing the content, regenerate the PDF:

```powershell
powershell -ExecutionPolicy Bypass -File .\build-pdf.ps1
```
