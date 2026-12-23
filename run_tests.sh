#!/bin/bash
# Runs the LoopKit test suite. `swift test` needs extra framework/library paths on
# this machine because only Command Line Tools are installed (no full Xcode) —
# Testing.framework and its runtime helper dylib live under CommandLineTools
# rather than the usual Xcode toolchain location.
set -euo pipefail
cd "$(dirname "$0")"

# Command Line Tools ship the macOS 27 SDK without the macro plugins SwiftUI and
# Swift Testing need (those come with full Xcode), so use a 26.x SDK if there is one.
if [ -z "${SDKROOT:-}" ] && [ "$(xcode-select -p)" = "/Library/Developer/CommandLineTools" ]; then
  SDK="$(ls -d /Library/Developer/CommandLineTools/SDKs/MacOSX26.*.sdk 2>/dev/null | sort -V | tail -1 || true)"
  if [ -n "$SDK" ]; then export SDKROOT="$SDK"; fi
fi

FRAMEWORKS="/Library/Developer/CommandLineTools/Library/Developer/Frameworks"
LIBS="/Library/Developer/CommandLineTools/Library/Developer/usr/lib"

DYLD_FRAMEWORK_PATH="$FRAMEWORKS" \
DYLD_LIBRARY_PATH="$LIBS" \
swift test --build-system native \
  -Xswiftc -F -Xswiftc "$FRAMEWORKS" \
  -Xlinker -F -Xlinker "$FRAMEWORKS" \
  -Xlinker -rpath -Xlinker "$FRAMEWORKS" \
  -Xlinker -rpath -Xlinker "$LIBS" \
  "$@"
