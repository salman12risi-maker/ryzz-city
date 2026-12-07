#!/usr/bin/env bash
set -Eeuo pipefail
PROJECT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
HOST="127.0.0.1"
PORT="${PORT:-8000}"
URL="http://${HOST}:${PORT}"
cd "$PROJECT_DIR"

if [[ ! -f "index.html" || ! -f "src/main.js.gz" || ! -f "src/style.css" ]]; then
  echo "File game tidak lengkap. Pastikan seluruh repository sudah ter-clone."
  exit 1
fi

if ! command -v python3 >/dev/null 2>&1; then
  echo "Pasang Python 3: sudo apt update && sudo apt install python3 -y"
  exit 1
fi

python3 - <<'PY'
from pathlib import Path
import gzip
source = Path("src/main.js.gz")
target = Path("src/main.js")
try:
    target.write_bytes(gzip.decompress(source.read_bytes()))
except Exception as exc:
    raise SystemExit(f"Gagal menyiapkan JavaScript game: {exc}")
PY

if ! python3 - "$HOST" "$PORT" <<'PY'
import socket, sys
s = socket.socket()
try:
    s.bind((sys.argv[1], int(sys.argv[2])))
except OSError:
    sys.exit(1)
finally:
    s.close()
PY
then
  echo "Port $PORT sedang digunakan. Coba: PORT=8001 bash START-UBUNTU.sh"
  exit 1
fi

echo "RYZZ CITY berjalan di $URL"
echo "Biarkan Terminal terbuka. Tekan Ctrl+C untuk berhenti."
if [[ "${NO_BROWSER:-0}" != "1" ]] && command -v xdg-open >/dev/null 2>&1; then
  (sleep 1; xdg-open "$URL" >/dev/null 2>&1 || true) &
fi
exec python3 -u -m http.server "$PORT" --bind "$HOST"
