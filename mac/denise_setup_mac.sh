#!/usr/bin/env bash
set -euo pipefail

echo "Denise setup helper for Mac"
echo "This only prepares GitHub CLI, Node/npm, and Higgsfield CLI. It will not process photos or use credits."
echo

if ! command -v gh >/dev/null 2>&1; then
  echo "GitHub CLI not found."
  if command -v brew >/dev/null 2>&1; then
    echo "Installing GitHub CLI with Homebrew..."
    brew install gh
  else
    echo "Please install GitHub CLI from: https://cli.github.com/"
  fi
else
  echo "GitHub CLI found."
fi

if ! command -v node >/dev/null 2>&1 || ! command -v npm >/dev/null 2>&1; then
  echo "Node.js/npm not found."
  if command -v brew >/dev/null 2>&1; then
    echo "Installing Node.js with Homebrew..."
    brew install node
  else
    echo "Please install Node.js LTS from: https://nodejs.org/"
  fi
else
  echo "Node.js/npm found."
fi

install_dir="$HOME/.snd_robot/higgsfield-cli"
higgsfield_bin="$install_dir/node_modules/.bin/higgsfield"

if [ ! -x "$higgsfield_bin" ]; then
  echo "Installing Higgsfield CLI into $install_dir ..."
  mkdir -p "$install_dir"
  npm install --prefix "$install_dir" @higgsfield/cli
else
  echo "Higgsfield CLI found at $higgsfield_bin"
fi

mkdir -p "$HOME/.snd_robot"
printf "%s\n" "$higgsfield_bin" > "$HOME/.snd_robot/higgsfield_cli_path"

echo
echo "Next login steps:"
echo "1. GitHub login:"
echo "   gh auth login --hostname github.com --git-protocol https --web"
echo "   If browser does not open, manually open https://github.com/login/device"
echo
echo "2. Higgsfield login:"
echo "   $higgsfield_bin auth login"
echo
echo "After both logins pass, ask Codex to install Denise from Sophia's private repo."
