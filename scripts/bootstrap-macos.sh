#!/usr/bin/env bash
set -euo pipefail

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew is required to install XcodeGen: https://brew.sh"
  exit 1
fi

if ! command -v xcodegen >/dev/null 2>&1; then
  brew install xcodegen
fi

xcodegen generate
swift test

xcodebuild test \
  -project ZoneCoachAI.xcodeproj \
  -scheme ZoneCoachAI \
  -destination 'platform=iOS Simulator,name=iPhone 16'
