#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
# Override with another available iPhone simulator, for example:
# DESTINATION='platform=iOS Simulator,name=iPhone 16,OS=18.5' ./Tests/run-tests.sh
xcodebuild \
  -project OutOfPlace.xcodeproj \
  -scheme OutOfPlace \
  -destination "${DESTINATION:-platform=iOS Simulator,name=iPhone 17 Pro,OS=26.0}" \
  -derivedDataPath .build/xcode-tests \
  -parallel-testing-enabled NO \
  CODE_SIGNING_ALLOWED=NO \
  test "$@"
