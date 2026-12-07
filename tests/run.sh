#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "==> Running Neovim test suite..."
NVIM_LOG_FILE="${TMPDIR:-/tmp}/railscasts-nvim.log" nvim --headless --clean -u NONE \
  --cmd "set rtp+=$ROOT_DIR" \
  -l tests/test_nvim.lua

echo "==> Running Vim test suite..."
vim --clean -Nu NONE -Es -V1 \
  --cmd "set rtp+=$ROOT_DIR" \
  -S tests/test_vim.vim
echo ""

echo "All Railscasts theme tests passed."
