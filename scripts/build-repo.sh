#!/bin/sh
# Build signed FreeBSD pkg(8) repository for GitHub Pages
set -eu

ABI="${1:-FreeBSD:15:amd64}"
CHANNEL="${2:-stable}"
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
SITE_DIR="${ROOT_DIR}/_site/${ABI}/${CHANNEL}"
ALL_DIR="${SITE_DIR}/All"
STAGE_DIR="$(mktemp -d)"

mkdir -p "${ALL_DIR}"

echo "=== Building ports in ${ROOT_DIR}/ports ==="
for port in "${ROOT_DIR}"/ports/*; do
    [ -d "${port}" ] || continue
    [ -f "${port}/+MANIFEST" ] || continue
    name="$(basename "${port}")"
    echo "Packaging ${name}..."
    pkg create -m "${port}" -r "${port}/files" -o "${ALL_DIR}"
done

echo "=== Generating pkg(8) repository metadata ==="
if [ -n "${THZ_SIGNING_KEY:-}" ]; then
    KEY_FILE="${STAGE_DIR}/repo.key"
    printf '%s\n' "${THZ_SIGNING_KEY}" > "${KEY_FILE}"
    chmod 600 "${KEY_FILE}"
    pkg repo "${SITE_DIR}" "${KEY_FILE}"
    rm -f "${KEY_FILE}"
else
    pkg repo "${SITE_DIR}"
fi

# Generate release-manifest.json for thz-update / thz-update-notifier
cat > "${ROOT_DIR}/_site/${ABI}/release-manifest.json" <<EOF
{
  "distro": "THZ-BSD Native",
  "abi": "${ABI}",
  "channel": "${CHANNEL}",
  "version": "15.1.0",
  "updated_at": "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
}
EOF

cat > "${ROOT_DIR}/_site/index.html" <<'EOF'
<!doctype html>
<html lang="en"><head><meta charset="utf-8"><title>THZ-BSD Ports Mirror</title></head>
<body style="background:#050914;color:#e2e8f0;font-family:monospace;padding:2rem">
<h1>THZ-BSD Native pkg(8) Mirror</h1>
<p>Stable repo: <code>FreeBSD:15:amd64/stable</code></p>
<p>Rolling repo: <code>FreeBSD:15:amd64/rolling</code></p>
</body></html>
EOF

rm -rf "${STAGE_DIR}"
echo "=== Repository built at ${SITE_DIR} ==="
