#!/bin/bash
set -e

PROJECT_ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$PROJECT_ROOT"

MODE="${1:-buck2}"

case "$MODE" in
  buck2|buck|b)
    exec buck2 run :run
    ;;
  spm|swift|s)
    echo "=== SPM fallback build ==="
    cd RustBackend && cargo build && cd "$PROJECT_ROOT"
    GEN_DIR="$PROJECT_ROOT/Sources/SwiftCrossUI-RustBackend-Template/Generated"
    rm -rf "$GEN_DIR" && mkdir -p "$GEN_DIR"
    cp RustBackend/generated/SwiftBridgeCore.swift "$GEN_DIR/"
    cp RustBackend/generated/rust-backend/rust-backend.swift "$GEN_DIR/"
    for f in "$GEN_DIR"/*.swift; do
        grep -q "import CRustBridge" "$f" || sed -i "1s/^/import CRustBridge\\n/" "$f"
    done
    swift build --product SwiftCrossUI-RustBackend-Template
    exec "$PROJECT_ROOT/.build/debug/SwiftCrossUI-RustBackend-Template"
    ;;
  bundler|bundle|bu)
    echo "=== Swift Bundler fallback ==="
    cd RustBackend && cargo build && cd "$PROJECT_ROOT"
    GEN_DIR="$PROJECT_ROOT/Sources/SwiftCrossUI-RustBackend-Template/Generated"
    rm -rf "$GEN_DIR" && mkdir -p "$GEN_DIR"
    cp RustBackend/generated/SwiftBridgeCore.swift "$GEN_DIR/"
    cp RustBackend/generated/rust-backend/rust-backend.swift "$GEN_DIR/"
    for f in "$GEN_DIR"/*.swift; do
        grep -q "import CRustBridge" "$f" || sed -i "1s/^/import CRustBridge\\n/" "$f"
    done
    swift-bundler run --platform linux --configuration debug
    ;;
  *)
    echo "Usage: ./build.sh [buck2|spm|bundler]"
    echo "  buck2   - buck2 build + run (default, fastest)"
    echo "  spm     - manual SPM build (fallback)"
    echo "  bundler - swift-bundler (fallback)"
    exit 1
    ;;
esac
