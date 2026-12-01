#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
# Guard: no raw print/console diagnostics outside .workspace/test/print_allowlist.txt.
"${LUA:-lua}" .workspace/test/no_raw_print.lua
# Runs actual housing services against host/SQL transport fixtures.
"${LUA:-lua}" .workspace/test/purchase.lua "${1:-server/main.lua}"
"${LUA:-lua}" .workspace/test/shell_exit.lua "${2:-client/main.lua}"
"${LUA:-lua}" .workspace/test/phase1.lua
"${LUA:-lua}" .workspace/test/storage.lua
"${LUA:-lua}" .workspace/test/doors.lua
"${LUA:-lua}" .workspace/test/app.lua

"${LUA:-lua}" .workspace/test/leases.lua
"${LUA:-lua}" .workspace/test/world.lua
"${LUA:-lua}" .workspace/test/scene.lua
"${LUA:-lua}" .workspace/test/admin.lua
"${LUA:-lua}" .workspace/test/contracts.lua
"${LUA:-lua}" .workspace/test/reconciliation.lua

"${LUA:-lua}" .workspace/test/legacy_access.lua
"${LUA:-lua}" .workspace/test/phone_compat.lua

"${LUA:-lua}" .workspace/test/stock_import.lua

"${LUA:-lua}" .workspace/test/legacy_sql.lua
"${LUA:-lua}" .workspace/test/schema.lua

"${LUA:-lua}" .workspace/test/legacy_fixtures.lua
"${LUA:-lua}" .workspace/test/fixtures_client.lua

"${LUA:-lua}" .workspace/test/shell_lifecycle.lua
