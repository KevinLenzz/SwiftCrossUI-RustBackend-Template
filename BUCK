load("//:consts.bzl", "PROJECT_NAME", "SWIFT_SRC_DIR", "GENERATED_SUBDIR", "C_BRIDGE_DIR", "APP_BINARY")

genrule(
    name = PROJECT_NAME,
    srcs = glob([
        "{}/**/*.swift".format(SWIFT_SRC_DIR),
        "{}/**/*".format(C_BRIDGE_DIR),
        "Package.swift",
        "Package.resolved",
        "Bundler.toml",
    ]),
    out = PROJECT_NAME,
    repo_relative_root = True,
    bash = """
        RUST_DIST="$(location //RustBackend:rust-output)"

        GEN_DIR="{src_dir}/{gen_sub}"
        mkdir -p "$GEN_DIR"
        cp "$RUST_DIST"/generated/*.swift "$GEN_DIR/"

        for f in "$GEN_DIR"/*.swift; do
            if ! grep -q "import CRustBridge" "$f"; then
                sed -i "1s/^/import CRustBridge\\\\n/" "$f"
            fi
        done

        mkdir -p RustBackend/target/debug \
                 RustBackend/generated/rust-backend
        cp "$RUST_DIST"/lib/*.a RustBackend/target/debug/
        cp "$RUST_DIST"/generated/SwiftBridgeCore.h RustBackend/generated/
        cp "$RUST_DIST"/generated/SwiftBridgeCore.swift RustBackend/generated/
        cp "$RUST_DIST"/generated/rust-backend.swift RustBackend/generated/
        cp "$RUST_DIST"/generated/rust-backend/rust-backend.h RustBackend/generated/rust-backend/

        swift build --product {name}
        cp {app_binary} "$OUT"
    """.format(
        src_dir = SWIFT_SRC_DIR,
        gen_sub = GENERATED_SUBDIR,
        name = PROJECT_NAME,
        app_binary = APP_BINARY,
    ),
    visibility = ["//..."],
)

command_alias(
    name = "run",
    exe = ":{}".format(PROJECT_NAME),
    visibility = ["//..."],
)
