# wasm-bindgen Performance Regression Test

This is a minimal reproduction case for the performance regression in wasm-bindgen 0.2.107.

## Prerequisites

```bash
# Install Rust wasm target
rustup target add wasm32-unknown-unknown

# Install wasm-bindgen-cli (test both versions)
cargo install wasm-bindgen-cli --version 0.2.106
# or
cargo install wasm-bindgen-cli --version 0.2.107
```

## Build & Test

```bash
# Build
chmod +x build.sh
./build.sh

# Serve
python3 -m http.server 8080

# Open browser
open http://localhost:8080
```

## Compare Versions

1. Install wasm-bindgen-cli 0.2.106, build, run benchmark, record results
2. Install wasm-bindgen-cli 0.2.107, build, run benchmark, record results
3. Compare the ops/sec values

## Expected Result

wasm-bindgen 0.2.107 should show ~30% slower performance compared to 0.2.106.
