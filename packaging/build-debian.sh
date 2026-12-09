#!/bin/sh
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
OWLY="$ROOT/owly"

if [ ! -x "$(command -v dpkg-deb 2>/dev/null || true)" ]; then
  echo "dpkg-deb is required: sudo apt-get install dpkg-dev" >&2
  exit 1
fi

if ! command -v cargo >/dev/null 2>&1; then
  if command -v rustup >/dev/null 2>&1; then
    rustup toolchain install stable
  else
    echo "Rust 1.88 or newer is required." >&2
    echo "Install rustup: https://rustup.rs/ or apt-get install cargo rustc" >&2
    exit 1
  fi
fi

cd "$OWLY"
OUT="$ROOT" cargo version >/dev/null
OUT="$ROOT" packaging/package.sh deb
