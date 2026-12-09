#!/bin/sh
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
OWLY="$ROOT/owly"

for tool in dpkg-deb dpkg-shlibdeps; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "$tool is required: sudo apt-get install dpkg-dev" >&2
    exit 1
  fi
done

if [ -f "$HOME/.cargo/env" ] && ! command -v cargo >/dev/null 2>&1; then
  . "$HOME/.cargo/env"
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

RUST_VERSION=$(rustc --version 2>/dev/null | awk '{print $2}')
if [ -z "$RUST_VERSION" ]; then
  echo "rustc was not found after Cargo setup." >&2
  exit 1
fi
RUST_MAJOR=$(printf '%s' "$RUST_VERSION" | cut -d. -f1)
RUST_MINOR=$(printf '%s' "$RUST_VERSION" | cut -d. -f2)
if [ "$RUST_MAJOR" -lt 1 ] || { [ "$RUST_MAJOR" -eq 1 ] && [ "$RUST_MINOR" -lt 88 ]; }; then
  echo "Owly requires Rust 1.88 or newer; found $RUST_VERSION." >&2
  exit 1
fi

cd "$OWLY"
OUT="$ROOT" packaging/package.sh deb
