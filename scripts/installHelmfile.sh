# Fetch the latest release tag automatically and download the Linux binary
VER=$(curl -s https://github.com | grep '"tag_name":' | sed -E 's/.*"v([^"]+)".*/\1/')
curl -LO "https://github.com{VER}/helmfile_${VER}_linux_amd64.tar.gz"

# Extract and move to your system PATH
tar -xzf "helmfile_${VER}_linux_amd64.tar.gz"
sudo mv helmfile /usr/local/bin/
rm "helmfile_${VER}_linux_amd64.tar.gz"

# Link MicroK8s's built-in helm and kubectl if standalone versions aren't installed
sudo ln -sf /snap/bin/microk8s.helm /usr/local/bin/helm
sudo ln -sf /snap/bin/microk8s.kubectl /usr/local/bin/kubectl