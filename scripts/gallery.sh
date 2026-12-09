#!/usr/bin/env bash
# Render the gallery of the landing pages: terminal captures of the documentation examples, as SVG images.
#
#   docs/public/gallery/<name>.svg and <name>-dark.svg    generated here, never edited by hand
#
# HERALD draws no figures: the gallery shows what its examples print. scripts/docs_examples.sh builds the library
# (fobis, mode static-gnu: gfortran and its MPI wrapper, on the CPU), compiles every example of docs/examples/src
# against it, runs them under mpirun and writes their outputs, which are free of timings, sizes and rank order, to
# docs/examples/output/ (the committed outputs: a run that differs from them fails the docs-examples check). Each image
# is a terminal window of 60 columns and at least 9 lines showing one or two of these outputs, rendered by
# scripts/ansi2svg.py in the documentation's colours (light and dark). Running it twice gives the same bytes.
#
# Usage: bash scripts/gallery.sh      (MPIFC=/path/to/mpif90: another MPI wrapper, as for docs_examples.sh)
set -euo pipefail
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
out=$root/docs/examples/output
gallery=$root/docs/public/gallery
export CUDA_VISIBLE_DEVICES= # the gallery shows CPU runs
bash "$root/scripts/docs_examples.sh"
mkdir -p "$gallery"
rm -f -- "$gallery"/*.svg
image() { # image NAME TITLE CAPTURE...
  local name=$1 title=$2; shift 2
  local captures=()
  for id in "$@"; do captures+=("$out/$id.txt"); done
  python3 "$root/scripts/ansi2svg.py" --theme light --cols 60 --rows 9 --title "$title" "${captures[@]}" \
          "$gallery/$name.svg"
  python3 "$root/scripts/ansi2svg.py" --theme dark --cols 60 --rows 9 --title "$title" "${captures[@]}" \
          "$gallery/$name-dark.svg"
}
image ranks        't01_ranks: 3 ranks'      t01_ranks
image errors       't02_errors: 2 ranks'     t02_errors t02_status
image timers       't03_timers: 2 ranks'     t03_timers
image memory       't04_memory: 2 ranks'     t04_memory
image communicator 't05_comm: 4 ranks'       t05_comm
image device       't06_device: 2 ranks'     t06_device
echo "gallery: $(ls "$gallery"/*.svg | wc -l) images in docs/public/gallery"
