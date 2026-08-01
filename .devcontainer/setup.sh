#!/bin/bash
set -e # Bricht das Skript ab, falls ein Befehl fehlschlägt

echo "=== start devcontainer setup ==="

echo "install cargo tools..."
curl -L --proto '=https' --tlsv1.2 -sSf https://raw.githubusercontent.com/cargo-bins/cargo-binstall/main/install-from-binstall-release.sh | bash
cargo binstall --no-confirm bacon cargo-audit cargo-nextest

echo "install additional dependencies..."

sudo apt-get update
# example for installing qt6 packages, if needed
# APT_OPTS="-y --no-install-recommends -o Dpkg::Options::=--force-all -o Dpkg::Options::=--force-unsafe-io"
# sudo apt-get install $APT_OPTS qt6-base-dev qt6-declarative-dev qt6-base-private-dev

sudo apt-get clean
sudo rm -rf /var/lib/apt/lists/*

echo "=== setup completed successfully ==="
