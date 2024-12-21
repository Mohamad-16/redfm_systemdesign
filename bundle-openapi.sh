#!/bin/bash

# Load nvm
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# Use Node.js 20
nvm use 20
echo "Using Node.js $(node -v)"
# Install redocly if not already installed
if ! command -v redocly &> /dev/null; then
    echo "Installing redocly..."
    npm install -g @redocly/cli
fi
echo "Using redocly $(redocly --version)"
echo 
# Bundle the OpenAPI specification into a single file
redocly bundle openapi/openapi.yaml --output openapi/bundled.yaml

echo "Building OpenAPI documentation..."
redocly build-docs openapi/bundled.yaml -o openapi/api-docs.html