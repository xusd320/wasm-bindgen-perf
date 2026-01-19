#!/bin/bash
set -e

cd "$(dirname "$0")"

echo "=== Building with wasm-bindgen $1 ==="

# Clean
rm -rf target pkg

# Build wasm
cargo build --release --target wasm32-unknown-unknown

# Run wasm-bindgen
wasm-bindgen target/wasm32-unknown-unknown/release/wasm_perf_test.wasm \
    --out-dir pkg \
    --target web

echo "=== Build complete ==="
echo "Run: python3 -m http.server 8080"
echo "Then open: http://localhost:8080"
