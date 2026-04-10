#!/bin/env bash
pandoc garage_ir_beam_notes.md -o garage_ir_beam_notes.pdf   --pdf-engine=xelatex   -V mainfont="DejaVu Serif" -V geometry:margin=0.5in   -V fontsize=9pt
