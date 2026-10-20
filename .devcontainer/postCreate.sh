#!/bin/bash
set -e

echo "=== Updating system ==="
sudo apt-get update -y
sudo apt-get install -y curl git tmux

echo "=== Installing Hermes Agent ==="
curl -fsSL https://hermes-agent.nousresearch.com/install.sh | bash

# Make sure hermes is on PATH
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc || true

echo "=== Preparing GitHub Copilot as default provider ==="
mkdir -p ~/.hermes

# Minimal config that prefers GitHub Copilot
cat > ~/.hermes/config.yaml << 'EOF'
model:
  provider: github-copilot
  default: auto
EOF

echo "=== Hermes installation complete ==="
hermes --version || true
echo ""
echo "Next step: run  hermes model  and select GitHub Copilot (or just start and authenticate when prompted)"
