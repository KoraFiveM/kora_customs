#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")/../.."
lua .workspace/test/catalog.lua
lua .workspace/test/camera.lua
lua .workspace/test/hornconfig.lua
lua .workspace/test/pauseconfig.lua
lua .workspace/test/previewguard.lua
lua .workspace/test/server.lua
lua .workspace/test/selfrepair.lua
lua .workspace/test/logging.lua
