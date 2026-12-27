#!/bin/sh
# Export print files, part pictures and renderings from the Fusion design "awtrix"
# and sort them into the folders of this repository.
# Needs Fusion with the document "awtrix" active and ../fusion-exporter next to this repository.
set -eu
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
../fusion-exporter/fusion_export.py --doc awtrix export --out "$tmp" \
    --width 800 --height 600 --visual shaded_edges \
    --render-width 842 --render-height 632 --no-full --no-zsb
for f in "$tmp"/stl/*.stl; do
    case $(basename "$f") in
        base_*) cp "$f" print/base/ ;;
        cover_*) cp "$f" print/cover/ ;;
        pushbutton_*) cp "$f" print/pushbutton/ ;;
        antislip.stl) cp "$f" print/antislip/ ;;
        diffusor.stl | grid_*) cp "$f" print/diffusor/ ;;
        *) echo "unexpected part: $f" >&2; exit 1 ;;
    esac
done
cp "$tmp"/png/*.png print/png/
for v in back left right top; do cp "$tmp/rendering/$v.png" instructions/renderings/; done
rm -rf "$tmp"
