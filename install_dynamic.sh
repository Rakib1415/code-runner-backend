#!/bin/bash
set -e

CONFIG_FILE="/opt/install_list.txt"

if [ ! -f "$CONFIG_FILE" ]; then
  echo "No install list found at $CONFIG_FILE"
  exit 0
fi

apt-get update

while read -r pkg; do
  case "$pkg" in
    vscode)
      echo "Installing VSCode..."
      wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > /etc/apt/trusted.gpg.d/microsoft.gpg
      echo "deb [arch=amd64] https://packages.microsoft.com/repos/code stable main" > /etc/apt/sources.list.d/vscode.list
      apt-get update && apt-get install -y code
      ;;
    nvidia)
      echo "Installing NVIDIA drivers..."
      apt-get install -y nvidia-driver-535
      ;;
    docker)
      echo "Installing Docker..."
      apt-get install -y docker.io
      ;;
    *)
      echo "Installing generic package: $pkg"
      apt-get install -y "$pkg" || echo "⚠️  Failed to install $pkg"
      ;;
  esac
done < "$CONFIG_FILE"

apt-get clean && rm -rf /var/lib/apt/lists/*
