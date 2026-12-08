#!/usr/bin/env bash
set -e

# Fetch the latest release version from GitHub API
VER=$(curl -s https://github.com | grep '"tag_name":' | sed -E 's/.*"v([^"]+)".*/\1/')

# Download, extract, and install to /usr/local/bin
curl -LO "https://github.com{VER}/helmfile_${VER}_linux_amd64.tar.gz"
tar -xzf "helmfile_${VER}_linux_amd64.tar.gz"
sudo mv helmfile /usr/local/bin/
rm -f "helmfile_${VER}_linux_amd64.tar.gz"

# Link MicroK8s helm and kubectl if standalone binaries aren't present
sudo ln -sf /snap/bin/microk8s.helm /usr/local/bin/helm
sudo ln -sf /snap/bin/microk8s.kubectl /usr/local/bin/kubectl

# Initialize helmfile plugins (helm-diff)
helmfile init --force
helmfile version
