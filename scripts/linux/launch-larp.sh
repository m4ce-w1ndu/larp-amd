#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

export WINEPREFIX="${WINEPREFIX:-$HOME/Games/umu/umu-default}"
export PROTONPATH="${PROTONPATH:-$HOME/.local/share/Steam/compatibilitytools.d/Proton-GE Latest}"
export WINEDLLOVERRIDES="${WINEDLLOVERRIDES:-d3dcompiler_47=n,b}"

export LARP_CACHE_DIR="${LARP_CACHE_DIR:-Z:$HOME/Games/larp-amd/cache}"
export LARP_DATA_DIR="${LARP_DATA_DIR:-Z:$HOME/Games/larp-amd/data}"
export LARP_SHADER_REPLACE="${LARP_SHADER_REPLACE:-Z:$HOME/Projects/larp-amd/target/shader-replace}"
export LARP_PIPELINE_BLOBS="${LARP_PIPELINE_BLOBS:-1}"
export LARP_PIPELINE_HOLD="${LARP_PIPELINE_HOLD:-drawn}"
export LARP_PIPELINE_WORKERS="${LARP_PIPELINE_WORKERS:-16}"
export LARP_NO_LIVE_QUADS="${LARP_NO_LIVE_QUADS:-35dff73759428365,43fc2af1f70920f1,59b1ba494f18c894,c10e7d95d8266d2a}"
export LARP_AMD_LEAVE_OUT="${LARP_AMD_LEAVE_OUT:-default,4cc64e0e379e2541}"
export LARP_TITLE_WATCHDOG="${LARP_TITLE_WATCHDOG:-0}"

LARP_EXE="${LARP_EXE:-Z:$HOME/Projects/larp-amd/target/x86_64-pc-windows-msvc/release/larp.exe}"
GAME_EXE="Z:${SCRIPT_DIR}/game_scarlett_master.exe"
LARP_LOG_FILE="${LARP_LOG_FILE:-Z:$HOME/Games/larp-amd/larp-last.log}"

exec umu-run cmd /c "$LARP_EXE run $GAME_EXE --execute $* >$LARP_LOG_FILE 2>&1"
