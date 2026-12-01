#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
latest=''
for folder in reports/*; do
    if [[ -f "$folder/$1" && ( -z "$latest" || "$folder/$1" -nt "$latest/$1" ) ]]; then
        latest="$folder"
    fi
done
[[ -n "$latest" ]] || { echo "No hay un reporte $1 disponible" >&2; exit 1; }
if [[ "$1" == cucumber.html ]]; then
    open "$latest/$1"
else
    port=${ALLURE_PORT:-8000}
    echo "Allure: http://127.0.0.1:$port/ (Ctrl+C para cerrar)"
    (sleep 1; open "http://127.0.0.1:$port/") &
    exec python3 -m http.server "$port" --bind 127.0.0.1 --directory "$latest/allure"
fi
