#!/usr/bin/env bash
set -euo pipefail

if [ -x "/Applications/RSCode.app/Contents/Resources/app/bin/code" ]; then
  rscode_bin="/Applications/RSCode.app/Contents/Resources/app/bin/code"
elif [ -x "${HOME}/Applications/RSCode.app/Contents/Resources/app/bin/code" ]; then
  rscode_bin="${HOME}/Applications/RSCode.app/Contents/Resources/app/bin/code"
elif command -v rscode >/dev/null 2>&1; then
  rscode_bin="$(command -v rscode)"
else
  echo "Error: RSCode CLI not found."
  echo "Make sure RSCode.app is installed in /Applications or that the 'rscode' command is available in PATH."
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
  "${rscode_bin}" --install-extension "${extension}"
done

echo "RSCode extensions installed successfully."
