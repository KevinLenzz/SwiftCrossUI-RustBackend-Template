#!/bin/bash
set -e
cd "$(dirname "$0")"

echo "=== Cleaning build artifacts (keeping fetched dependencies) ==="

if [ -d ".build" ]; then
    echo "  Cleaning .build/ (keeping checkouts)"
    for sub in .build/*/; do
        case "$sub" in
            .build/checkouts/|.build/repositories/) continue ;;
            *) chmod -R u+rwx "$sub" 2>/dev/null || true
               rm -rf "$sub" 2>/dev/null || true ;;
        esac
    done
    rm -f .build/build.db .build/debug.yaml .build/plugin-tools.db .build/plugin-tools.yaml .build/workspace-state.json 2>/dev/null || true
fi

if [ -d "RustBackend/target" ]; then
    echo "  Removing RustBackend/target/"
    chmod -R u+rwx RustBackend/target 2>/dev/null || true
    rm -rf RustBackend/target
fi

if [ -d "RustBackend/generated" ]; then
    echo "  Removing RustBackend/generated/"
    chmod -R u+rwx RustBackend/generated 2>/dev/null || true
    rm -rf RustBackend/generated
fi

if [ -d "Sources/SwiftCrossUI-RustBackend-Template/Generated" ]; then
    echo "  Removing Sources/SwiftCrossUI-RustBackend-Template/Generated/"
    chmod -R u+rwx Sources/SwiftCrossUI-RustBackend-Template/Generated 2>/dev/null || true
    rm -rf Sources/SwiftCrossUI-RustBackend-Template/Generated
fi

if [ -d ".swiftpm" ]; then
    echo "  Removing .swiftpm/"
    chmod -R u+rwx .swiftpm 2>/dev/null || true
    rm -rf .swiftpm
fi

buck2 clean 2>/dev/null || true
echo "Done. Run ./build.sh to rebuild."
