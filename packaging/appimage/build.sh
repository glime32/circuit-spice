#!/bin/sh
# Needs packaging/appimage/icon.png. Run from the repository root on x86-64 Linux.
set -e
out=${1:-dist}
work=$(mktemp -d)
python=python3.13.17-cp313-cp313-manylinux2014_x86_64.AppImage
curl -fsSL -o "$work/python.AppImage" "https://github.com/niess/python-appimage/releases/download/python3.13/$python"
curl -fsSL -o "$work/tool" https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage
chmod +x "$work/python.AppImage" "$work/tool"
(cd "$work" && ./python.AppImage --appimage-extract >/dev/null)
app=$work/squashfs-root
rm "$app"/*.desktop "$app"/*.png "$app/.DirIcon"
install -m644 circuit.py "$app/circuit.py"
cp -r exemples "$app/exemples"
printf '#!/bin/sh\nhere=$(dirname "$(readlink -f "$0")")\nexec "$here/usr/bin/python3" "$here/circuit.py" "$@"\n' > "$app/AppRun"
chmod +x "$app/AppRun"
cp packaging/appimage/icon.png "$app/circuit-spice.png"
printf '[Desktop Entry]\nType=Application\nName=circuit-spice\nExec=circuit-spice\nIcon=circuit-spice\nCategories=Science;\nTerminal=true\n' > "$app/circuit-spice.desktop"
mkdir -p "$out"
ARCH=x86_64 "$work/tool" --appimage-extract-and-run "$app" "$out/circuit-spice-x86_64.AppImage"
"$out/circuit-spice-x86_64.AppImage" --appimage-extract-and-run --version
rm -r "$work"
