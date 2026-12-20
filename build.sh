#!/usr/bin/env bash
set -euo pipefail

if [[ -z "${HUGO_VERSION:-}" ]]; then
  HUGO_VERSION="$(sed -nE 's/^[[:space:]]*hugo-extended[[:space:]]*=[[:space:]]*"([^"]+)".*/\1/p' mise.toml | head -n1)"
fi
HUGO_VERSION="${HUGO_VERSION#extended_}"

if [[ -z "${HUGO_VERSION}" ]]; then
  echo "Error: could not determine Hugo version from HUGO_VERSION or mise.toml" >&2
  exit 1
fi

HUGO_DIR="${PWD}/.hugo-bin"

echo "Installing Hugo Extended v${HUGO_VERSION}..."
mkdir -p "${HUGO_DIR}"
curl -fsSL "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_extended_${HUGO_VERSION}_linux-amd64.tar.gz" \
  | tar -xz -C "${HUGO_DIR}"

export PATH="${HUGO_DIR}:${PATH}"
hugo version

bun run build
