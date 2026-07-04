#!/bin/bash
set -e

echo "=== Updating Void Development Environment ==="

# Update system packages
xbps-install -Suy -y

# Update Python packages
pip3 install --upgrade --user \
    fastapi \
    uvicorn \
    pydantic \
    httpx \
    requests \
    paddlepaddle \
    paddleocr \
    ultralytics

# Update Node global packages
npm update -g

# Update Claude Code
curl -fsSL https://claude.ai/install.sh | bash

echo ""
echo "=== Update completed! ==="