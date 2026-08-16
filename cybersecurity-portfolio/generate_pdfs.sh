#!/bin/bash
# generate_pdfs.sh - generate PDFs from markdown using pandoc
set -e
pandoc cybersecurity-portfolio/EXECUTIVE_SUMMARY.md -o cybersecurity-portfolio/EXECUTIVE_SUMMARY.pdf --pdf-engine=wkhtmltopdf
pandoc cybersecurity-portfolio/POSTMORTEM_ONE_PAGE.md -o cybersecurity-portfolio/POSTMORTEM_ONE_PAGE.pdf --pdf-engine=wkhtmltopdf
pandoc cybersecurity-portfolio/INTERVIEW_DECK.md -t beamer -o cybersecurity-portfolio/INTERVIEW_DECK.pdf || true

echo "PDF generation attempted — check output files or run commands locally if pandoc setup differs."
