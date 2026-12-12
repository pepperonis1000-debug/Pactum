#!/usr/bin/env bash
# Local build. Requires: Node 20+, JDK 17, Android SDK (ANDROID_HOME set).
set -euo pipefail
npm install
npx expo prebuild --platform android --no-install
(cd android && ./gradlew assembleRelease)
cp android/app/build/outputs/apk/release/app-release.apk Pactum.apk
echo "Done: $(pwd)/Pactum.apk"
