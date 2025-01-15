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
redocly bundle openapi/cms-openapi.yaml --output openapi/json/cms --ext json
redocly bundle openapi/customer-openapi.yaml --output openapi/json/customer --ext json
redocly bundle openapi/station-openapi.yaml --output openapi/json/station --ext json
redocly bundle openapi/show-openapi.yaml --output openapi/json/show --ext json
redocly bundle openapi/media-openapi.yaml --output openapi/json/media --ext json
redocly bundle openapi/event-openapi.yaml --output openapi/json/event --ext json
redocly bundle openapi/contest-openapi.yaml --output openapi/json/contest --ext json
redocly bundle openapi/user-preference-openapi.yaml --output openapi/json/user-preference --ext json
redocly bundle openapi/profile-openapi.yaml --output openapi/json/profile --ext json
redocly bundle openapi/poll-openapi.yaml --output openapi/json/poll --ext json
redocly bundle openapi/master-openapi.yaml --output openapi/json/master --ext json
redocly bundle openapi/content-openapi.yaml --output openapi/json/content --ext json
redocly bundle openapi/file-upload-openapi.yaml --output openapi/json/file-upload --ext json
redocly bundle openapi/all-openapi.yaml --output openapi/json/all --ext json
