#!/bin/bash

# Load nvm
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"

# Use Node.js 20
nvm use 20

# Install redocly if not already installed
if ! command -v redocly &> /dev/null; then
    npm install -g @redocly/cli
fi

# Bundle the OpenAPI specification into a single file
redocly bundle openapi/openapi.yaml --output openapi/bundled.yaml
redocly build-docs openapi/bundled.yaml -o openapi/api-docs.html