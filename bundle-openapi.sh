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
redocly build-docs openapi/bundled/cms-bundled.yaml -o openapi/api-docs/cms.html
redocly bundle openapi/cms-openapi.yaml --output openapi/json/cms --ext json

redocly bundle openapi/customer-openapi.yaml --output openapi/bundled/customer-bundled.yaml
redocly build-docs openapi/bundled/customer-bundled.yaml -o openapi/api-docs/customer.html
redocly bundle openapi/customer-openapi.yaml --output openapi/json/customer --ext json


redocly bundle openapi/station-openapi.yaml --output openapi/bundled/station-bundled.yaml
redocly build-docs openapi/bundled/station-bundled.yaml -o openapi/api-docs/station.html
redocly bundle openapi/station-openapi.yaml --output openapi/json/station --ext json

redocly bundle openapi/show-openapi.yaml --output openapi/bundled/show-bundled.yaml
redocly build-docs openapi/bundled/show-bundled.yaml -o openapi/api-docs/show.html
redocly bundle openapi/show-openapi.yaml --output openapi/json/show --ext json

redocly bundle openapi/media-openapi.yaml --output openapi/bundled/media-bundled.yaml
redocly build-docs openapi/bundled/media-bundled.yaml -o openapi/api-docs/media.html
redocly bundle openapi/media-openapi.yaml --output openapi/json/media --ext json

redocly bundle openapi/event-openapi.yaml --output openapi/bundled/event-bundled.yaml
redocly build-docs openapi/bundled/event-bundled.yaml -o openapi/api-docs/event.html
redocly bundle openapi/event-openapi.yaml --output openapi/json/event --ext json

redocly bundle openapi/contest-openapi.yaml --output openapi/bundled/contest-bundled.yaml
redocly build-docs openapi/bundled/contest-bundled.yaml -o openapi/api-docs/contest.html
redocly bundle openapi/contest-openapi.yaml --output openapi/json/contest --ext json

redocly bundle openapi/user-preference-openapi.yaml --output openapi/bundled/user-preference-bundled.yaml
redocly build-docs openapi/bundled/user-preference-bundled.yaml -o openapi/api-docs/user-preference.html
redocly bundle openapi/user-preference-openapi.yaml --output openapi/json/user-preference --ext json

redocly bundle openapi/profile-openapi.yaml --output openapi/bundled/profile-bundled.yaml
redocly build-docs openapi/bundled/profile-bundled.yaml -o openapi/api-docs/profile.html
redocly bundle openapi/profile-openapi.yaml --output openapi/json/profile --ext json

redocly bundle openapi/poll-openapi.yaml --output openapi/bundled/poll-bundled.yaml
redocly build-docs openapi/bundled/poll-bundled.yaml -o openapi/api-docs/poll.html
redocly bundle openapi/poll-openapi.yaml --output openapi/json/poll --ext json

redocly bundle openapi/master-openapi.yaml --output openapi/bundled/master-bundled.yaml
redocly build-docs openapi/bundled/master-bundled.yaml -o openapi/api-docs/master.html
redocly bundle openapi/master-openapi.yaml --output openapi/json/master --ext json

redocly bundle openapi/content-openapi.yaml --output openapi/bundled/content-bundled.yaml
redocly build-docs openapi/bundled/content-bundled.yaml -o openapi/api-docs/content.html
redocly bundle openapi/content-openapi.yaml --output openapi/json/content --ext json

redocly bundle openapi/file-upload-openapi.yaml --output openapi/bundled/file-upload-bundled.yaml
redocly build-docs openapi/bundled/file-upload-bundled.yaml -o openapi/api-docs/file-upload.html
redocly bundle openapi/file-upload-openapi.yaml --output openapi/json/file-upload --ext json


redocly bundle openapi/all-openapi.yaml --output openapi/bundled/all-bundled.yaml
redocly build-docs openapi/bundled/all-bundled.yaml -o openapi/api-docs/all.html
redocly bundle openapi/all-openapi.yaml --output openapi/json/all --ext json


echo "OpenAPI documentation built successfully. Check openapi/api-docs for the generated HTML files."
