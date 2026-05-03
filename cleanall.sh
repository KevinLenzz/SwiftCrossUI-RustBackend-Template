#!/bin/bash
set -e
cd "$(dirname "$0")"

echo "=== Cleaning everything ==="

for d in .build RustBackend/target RustBackend/generated Sources/SwiftCrossUI-RustBackend-Template/Generated .swiftpm; do
    if [ -d "$d" ]; then
        echo "  Removing $d/"
        chmod -R u+rwx "$d" 2>/dev/null || true
        rm -rf "$d" 2>/dev/null || true
        if [ -d "$d" ]; then
            echo "  WARNING: Could not fully remove $d/"
            find "$d" -maxdepth 1 -exec chmod -R u+rwx {} \; 2>/dev/null
            rm -rf "$d" 2>/dev/null || true
        fi
    fi
done

buck2 clean 2>/dev/null || true
echo "Done."
