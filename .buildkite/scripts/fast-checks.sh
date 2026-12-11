#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."

export PATH="$HOME/.nvm/versions/node/v22.22.1/bin:$HOME/.cargo/bin:/opt/homebrew/bin:$PATH"

npm ci --ignore-scripts --no-audit --no-fund
npm run format:check
node --check tools/release.mjs
node --check packages/neiv/scripts/build-frontend.mjs
node --check packages/neiv/scripts/install-frontend.mjs
npm install --prefix packages/neiv --package-lock=false --ignore-scripts --no-audit --no-fund
node packages/neiv/scripts/build-frontend.mjs
node tests/discovery-test.mjs
node tests/callback-generator.mjs
node tests/install-frontend-test.mjs
