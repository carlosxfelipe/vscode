#!/usr/bin/env bash
set -euo pipefail

if ! command -v antigravity >/dev/null 2>&1; then
  echo "Error: 'antigravity' command not found in PATH."
  echo "Install Antigravity and make sure the 'antigravity' command is available in your terminal."
  exit 1
fi

extensions=(
  "astral-sh.ty"
  "astro-build.astro-vscode"
  "bruno-api-client.bruno"
  "charliermarsh.ruff"
  "csharpier.csharpier-vscode"
  "dart-code.dart-code"
  "dart-code.flutter"
  "dbaeumer.vscode-eslint"
  "denoland.vscode-deno"
  "eamodio.gitlens"
  "esbenp.prettier-vscode"
  "formulahendry.code-runner"
  "fwcd.kotlin"
  "golang.go"
  "llvm-vs-code-extensions.vscode-clangd"
  "midudev.better-svg"
  "ms-python.debugpy"
  "naumovs.color-highlight"
  "pkief.material-icon-theme"
  "rocketseat.theme-omni"
  "tyriar.lorem-ipsum"
  "usernamehw.errorlens"
)

for extension in "${extensions[@]}"; do
  echo "Installing ${extension}..."
  antigravity --install-extension "${extension}"
done

echo "Antigravity extensions installed successfully."
