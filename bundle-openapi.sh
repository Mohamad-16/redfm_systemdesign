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

redocly bundle openapi/cms-openapi.yaml --output openapi/bundled/cms-bundled.yaml
redocly bundle openapi/customer-openapi.yaml --output openapi/bundled/customer-bundled.yaml
redocly bundle openapi/station-openapi.yaml --output openapi/bundled/station-bundled.yaml
redocly bundle openapi/show-openapi.yaml --output openapi/bundled/show-bundled.yaml
redocly bundle openapi/media-openapi.yaml --output openapi/bundled/media-bundled.yaml
redocly bundle openapi/event-openapi.yaml --output openapi/bundled/event-bundled.yaml
redocly bundle openapi/contest-openapi.yaml --output openapi/bundled/contest-bundled.yaml
redocly bundle openapi/user-preference-openapi.yaml --output openapi/bundled/user-preference-bundled.yaml
redocly bundle openapi/profile-openapi.yaml --output openapi/bundled/profile-bundled.yaml
redocly bundle openapi/poll-openapi.yaml --output openapi/bundled/poll-bundled.yaml
redocly bundle openapi/master-openapi.yaml --output openapi/bundled/master-bundled.yaml
redocly bundle openapi/content-openapi.yaml --output openapi/bundled/content-bundled.yaml
redocly bundle openapi/file-upload-openapi.yaml --output openapi/bundled/file-upload-bundled.yaml


echo "Building OpenAPI documentation..."
redocly build-docs openapi/bundled/cms-bundled.yaml -o openapi/api-docs/cms.html
redocly build-docs openapi/bundled/customer-bundled.yaml -o openapi/api-docs/customer.html
redocly build-docs openapi/bundled/station-bundled.yaml -o openapi/api-docs/station.html
redocly build-docs openapi/bundled/show-bundled.yaml -o openapi/api-docs/show.html
redocly build-docs openapi/bundled/media-bundled.yaml -o openapi/api-docs/media.html
redocly build-docs openapi/bundled/event-bundled.yaml -o openapi/api-docs/event.html
redocly build-docs openapi/bundled/contest-bundled.yaml -o openapi/api-docs/contest.html
redocly build-docs openapi/bundled/user-preference-bundled.yaml -o openapi/api-docs/user-preference.html
redocly build-docs openapi/bundled/profile-bundled.yaml -o openapi/api-docs/profile.html
redocly build-docs openapi/bundled/poll-bundled.yaml -o openapi/api-docs/poll.html
redocly build-docs openapi/bundled/master-bundled.yaml -o openapi/api-docs/master.html
redocly build-docs openapi/bundled/content-bundled.yaml -o openapi/api-docs/content.html
redocly build-docs openapi/bundled/file-upload-bundled.yaml -o openapi/api-docs/file-upload.html
