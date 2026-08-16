# Architecture Diagram — PNG export instructions

I included a high-resolution SVG (ARCHITECTURE_DIAGRAM_FINAL.svg). To export a PNG suitable for slides or PDFs, run the following locally or in CI:

Using rsvg-convert (libRSVG) or inkscape:
- rsvg-convert -w 2400 -h 1200 cybersecurity-portfolio/ARCHITECTURE_DIAGRAM_FINAL.svg -o cybersecurity-portfolio/ARCHITECTURE_DIAGRAM_FINAL.png

Or with Inkscape:
- inkscape cybersecurity-portfolio/ARCHITECTURE_DIAGRAM_FINAL.svg --export-type=png --export-width=2400 --export-filename=cybersecurity-portfolio/ARCHITECTURE_DIAGRAM_FINAL.png

I can run this for you and commit the PNG if you give me permission to generate binary artifacts in the repo. Reply “Generate and commit PNG” to authorize.
