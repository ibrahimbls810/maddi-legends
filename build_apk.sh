#!/usr/bin/env bash
set -euo pipefail

ROOT="/home/antigravity/maddi-legends-android"
ANDROID_DIR="$ROOT/android"
DIST_DIR="$ROOT/dist"
BUILD_DIR="$ROOT/build"

SDK="/opt/android-sdk"
BUILD_TOOLS="$SDK/build-tools/35.0.0"
PLATFORM="$SDK/platforms/android-35/android.jar"

AAPT2="$BUILD_TOOLS/aapt2"
D8="$BUILD_TOOLS/d8"
ZIPALIGN="$BUILD_TOOLS/zipalign"
APKSIGNER="$BUILD_TOOLS/apksigner"

rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR/compiled" "$BUILD_DIR/gen" "$BUILD_DIR/classes" "$BUILD_DIR/dex" "$DIST_DIR"

# Sync latest web/index.html into Android assets
cp "$ROOT/web/index.html" "$ANDROID_DIR/assets/www/index.html"

echo "[1/6] Compiling resources with aapt2..."
"$AAPT2" compile --dir "$ANDROID_DIR/res" -o "$BUILD_DIR/compiled/res.zip"

echo "[2/6] Linking APK and generating R.java..."
"$AAPT2" link \
  -o "$BUILD_DIR/unsigned.apk" \
  -I "$PLATFORM" \
  --manifest "$ANDROID_DIR/AndroidManifest.xml" \
  --java "$BUILD_DIR/gen" \
  -A "$ANDROID_DIR/assets" \
  "$BUILD_DIR/compiled/res.zip" \
  --auto-add-overlay

echo "[3/6] Compiling Java sources..."
javac --release 11 \
  -classpath "$PLATFORM" \
  -d "$BUILD_DIR/classes" \
  "$BUILD_DIR/gen/com/maddilegends/game/R.java" \
  "$ANDROID_DIR/src/com/maddilegends/game/MainActivity.java"

echo "[4/6] Dexing bytecode with d8..."
find "$BUILD_DIR/classes" -name "*.class" > "$BUILD_DIR/classes.list"
"$D8" --min-api 24 --lib "$PLATFORM" --output "$BUILD_DIR/dex" @"$BUILD_DIR/classes.list"

# Inject classes.dex into the APK
(cd "$BUILD_DIR/dex" && zip -q -u "$BUILD_DIR/unsigned.apk" classes.dex)

echo "[5/6] Aligning APK with zipalign..."
"$ZIPALIGN" -f -p 4 "$BUILD_DIR/unsigned.apk" "$BUILD_DIR/aligned.apk"

KEYSTORE="$ROOT/maddi-release.jks"
if [ ! -f "$KEYSTORE" ]; then
  echo "Creating signing keystore..."
  keytool -genkeypair -v \
    -keystore "$KEYSTORE" \
    -storepass "maddilegends" \
    -keypass "maddilegends" \
    -alias "maddi" \
    -keyalg RSA \
    -keysize 2048 \
    -validity 10000 \
    -dname "CN=Maddi Legends, OU=Game, O=Maddi, L=Algiers, ST=Algiers, C=DZ" >/dev/null 2>&1
fi

echo "[6/6] Signing and verifying APK..."
FINAL_APK="$DIST_DIR/MaddiLegends.apk"
"$APKSIGNER" sign \
  --ks "$KEYSTORE" \
  --ks-pass pass:maddilegends \
  --key-pass pass:maddilegends \
  --ks-key-alias maddi \
  --v1-signing-enabled true \
  --v2-signing-enabled true \
  --v3-signing-enabled true \
  --out "$FINAL_APK" \
  "$BUILD_DIR/aligned.apk"

"$APKSIGNER" verify --verbose "$FINAL_APK"
ls -lh "$FINAL_APK"
echo "APK_BUILD_SUCCESS: $FINAL_APK"
