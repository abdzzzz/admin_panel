#!/usr/bin/env bash
# تشغيل التطبيق بهوية فكرة
# الاستخدام: tool/run_fekra.sh [device]   (الافتراضي: macos)
set -e
cd "$(dirname "$0")/.."
DEVICE="${1:-macos}"
flutter run -d "$DEVICE" \
  --dart-define=BRAND=fekra \
  --dart-define-from-file=env/fekra.env.json
