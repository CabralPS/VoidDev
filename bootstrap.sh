#!/bin/bash
set -e

echo "=== Void Linux Development Bootstrap ==="

# Update system
xbps-install -Suy -y

# Install base development tools
xbps-install -y \
    base-devel \
    git \
    curl \
    wget \
    vim \
    htop \
    tree \
    jq \
    ripgrep \
    fd

# Install Python
xbps-install -y \
    python3 \
    python3-pip \
    python3-venv

# Install Node.js
xbps-install -y nodejs npm

# Install Java (OpenJDK)
xbps-install -y openjdk17 maven

# Install Docker CLI (for Docker Desktop integration)
xbps-install -y docker-cli

# Install Claude Code
if ! command -v claude &> /dev/null; then
    curl -fsSL https://claude.ai/install.sh | bash
fi

# Install Codex CLI
npm install -g @openai/codex

# Install Kilo
if ! command -v kilo &> /dev/null; then
    npm install -g @kilo/cli
fi

# Install Python packages
pip3 install --user \
    fastapi \
    uvicorn \
    pydantic \
    python-multipart \
    httpx \
    requests \
    paddlepaddle \
    paddleocr \
    opencv-python-headless

# Install YOLO (ultralytics)
pip3 install --user ultralytics

# Configure environment
cat >> ~/.bashrc << 'EOF'

# Development aliases
alias ll='ls -la'
alias projects='cd ~/projects'
alias docker-desktop='docker version'

# AWS CLI completion
complete -C /usr/bin/aws_completer aws 2>/dev/null || true
EOF

echo ""
echo "=== Bootstrap completed! ==="
echo "Restart your shell or run: source ~/.bashrc"