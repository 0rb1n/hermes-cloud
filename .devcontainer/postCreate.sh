#!/bin/bash
set -e

echo "=== Updating system ==="
sudo apt-get update -y
sudo apt-get install -y curl git tmux

echo "=== Installing Hermes Agent ==="
curl -fsSL https://hermes-agent.nousresearch.com/install.sh | bash

# Make sure hermes is on PATH for the vscode user
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc || true

echo "=== Hermes installation complete ==="
hermes --version || true
