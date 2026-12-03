#!/usr/bin/env bash
# Copyright (c) 2026 DraftCraft Engineering Ventures {D.E.V.} and contributors.
# SPDX-License-Identifier: MIT OR Apache-2.0
# Builds the plugin's component and its installable package, target/nc1-importer.zip.
# Needs Rust with the wasm32-unknown-unknown target, wasm-tools and zip.
set -euo pipefail
cd "$(dirname "$0")/.."
cargo build --release --target wasm32-unknown-unknown
wasm-tools component new target/wasm32-unknown-unknown/release/nc1_importer.wasm -o nc1-importer/nc1-importer.wasm
rm -f target/nc1-importer.zip
(cd nc1-importer && zip -q ../target/nc1-importer.zip plugin.json nc1-importer.wasm)
echo "target/nc1-importer.zip"
