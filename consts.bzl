# 项目集中配置。
# 更改 PROJECT_NAME 后，需要同步：
#   1. 重命名 Sources/<旧名>/ → Sources/<新名>/
#   2. 更新 Package.swift 中的 name 和 path
#   3. 更新 Bundler.toml 中的 [apps.<name>] 和 product
#   4. 更新 .buckconfig 中的 [alias]（如需要）
#
# 用法: load("//:consts.bzl", "PROJECT_NAME", ...)

PROJECT_NAME = "SwiftCrossUI-RustBackend-Template"

RUST_CRATE_NAME = "rust-backend"

RUST_LIB_NAME = RUST_CRATE_NAME.replace("-", "_")

RUST_DIR = "RustBackend"

SWIFT_SRC_DIR = "Sources/{}".format(PROJECT_NAME)

C_BRIDGE_DIR = "Sources/CRustBridge"

GENERATED_SUBDIR = "Generated"

BUILD_OUT_DIR = ".build"

SPM_BUILD_DIR = "{}/debug".format(BUILD_OUT_DIR)

APP_BINARY = "{}/{}".format(SPM_BUILD_DIR, PROJECT_NAME)

