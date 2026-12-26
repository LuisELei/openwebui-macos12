#!/usr/bin/env bash
# Unofficial standalone install of Open WebUI 0.14.1 for macOS 12 (Intel).
# Requires a standalone Python 3.12 (not the one bundled with the desktop 
app).
set -euo pipefail

VERSION="0.14.1"
ENV_DIR="${HOME}/openwebui-standalone"
PY="/usr/local/bin/python3.12"
[ -x "$PY" ] || PY="$(command -v python3.12 || true)"

if [ -z "${PY:-}" ] || ! "$PY" -c 'import sys; sys.exit(0 if 
sys.version_info[:2]==(3,12) else 1)'; then
  echo "Python 3.12 is required. Install it with: brew install 
python@3.12"
  exit 1
fi

"$PY" -m venv "$ENV_DIR"
"$ENV_DIR/bin/pip" install --only-binary :all: "open-webui==${VERSION}" 
--no-deps
"$ENV_DIR/bin/python3.12" -c "import importlib.metadata as m; [print(r) 
for r in m.requires('open-webui') if 'opencv' not in r and 'extra' not in 
r]" > "$ENV_DIR/requirements-resolved.txt"
sed -i '' \
  -e 's/brotlicffi==1.2.1.0/brotlicffi==1.1.0.0/' \
  -e 's/google-re2==1.1.20251105/google-re2==1.1.20240702/' \
  -e 's/onnxruntime==1.26.0/onnxruntime==1.19.2/' \
  -e 's/transformers==5.5.4/transformers==4.57.6/' \
  "$ENV_DIR/requirements-resolved.txt"
"$ENV_DIR/bin/pip" install --only-binary :all: -r 
"$ENV_DIR/requirements-resolved.txt"
echo "Installation complete. Start the server with: 
${ENV_DIR}/bin/open-webui serve --port 8080"
