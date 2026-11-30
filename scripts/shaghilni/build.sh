#!/usr/bin/env bash
# Builds the app from a pnpm monorepo for an emulator or simulator, with no server:
# the app then answers from its built-in sample data. Run from the app folder.
# Usage: build.sh android|ios
set -euxo pipefail
PLATFORM=$1
APP=$PWD
ROOT=$(cd ../.. && pwd)
export CI=1
export EXPO_PUBLIC_API_URL=https://offline.invalid   # a name that never resolves
export EXPO_GO_PREVIEW=true                          # the app config then leaves out over-the-air updates
npm install -g pnpm@10.26.1
cd "$ROOT"
# The workspace leaves out native binaries for other systems than its own host: put them back
sed -i.bak -E '/>.*: *.-.$/d' pnpm-workspace.yaml
pnpm install --no-frozen-lockfile --filter '@workspace/shaghilni-mobile...'
cd "$APP"
pnpm exec expo prebuild --platform "$PLATFORM" --no-install
if [ "$PLATFORM" = android ]; then
  cd android
  ./gradlew assembleRelease -PreactNativeArchitectures=x86_64 "-Dorg.gradle.jvmargs=-Xmx4g -XX:MaxMetaspaceSize=1g"
else
  cd ios
  pod install
  WS=$(ls -d ./*.xcworkspace | head -1)
  xcodebuild -workspace "$WS" -scheme "$(basename "$WS" .xcworkspace)" -configuration Release -sdk iphonesimulator \
    -destination 'generic/platform=iOS Simulator' -derivedDataPath "$RUNNER_TEMP/dd" \
    EXCLUDED_ARCHS=x86_64 ONLY_ACTIVE_ARCH=YES CODE_SIGNING_ALLOWED=NO build
  mkdir -p "$APP/ci-out"
  cp -R "$(find "$RUNNER_TEMP/dd/Build/Products/Release-iphonesimulator" -maxdepth 1 -name '*.app' | head -1)" "$APP/ci-out/app.app"
fi
