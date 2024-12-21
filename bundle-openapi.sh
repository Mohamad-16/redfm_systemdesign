#!/bin/bash

# Load nvm
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

set -e

# Use Node.js 20
nvm use 20

# Check if redocly is installed globally
if ! npm list -g @redocly/cli &> /dev/null; then
    echo "Installing redocly..."
    echo
    npm install -g @redocly/cli
fi

# Source the updated PATH to include newly installed packages
source ~/.bashrc

echo "Using redocly $(redocly --version)"
echo 

# Bundle the OpenAPI specification into a single file
redocly bundle openapi/openapi.yaml --output openapi/bundled.yaml

echo "Building OpenAPI documentation..."
redocly build-docs openapi/bundled.yaml -o openapi/api-docs.html