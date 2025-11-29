#!/bin/bash

echo "=========================================="
echo "Building Foodash App"
echo "=========================================="

# Set Java Home
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
export PATH=$JAVA_HOME/bin:$PATH

echo "Using Java:"
java -version

echo ""
echo "Step 1: Cleaning previous build..."
flutter clean
rm -rf android/.gradle android/app/build android/build

echo ""
echo "Step 2: Getting dependencies..."
flutter pub get

echo ""
echo "Step 3: Building APK (this will take 2-5 minutes)..."
echo "Please wait and DO NOT cancel..."
flutter build apk --debug

if [ $? -eq 0 ]; then
    echo ""
    echo "=========================================="
    echo "✓ BUILD SUCCESSFUL!"
    echo "=========================================="
    echo "APK location: build/app/outputs/flutter-apk/app-debug.apk"
    echo ""
    echo "To install on device:"
    echo "flutter install"
else
    echo ""
    echo "=========================================="
    echo "✗ BUILD FAILED"
    echo "=========================================="
    echo "Check errors above"
fi
