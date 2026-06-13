#!/usr/bin/env bash
# تشغيل التطبيق بهوية TechGate
# الاستخدام: tool/run_techgate.sh [device]   (الافتراضي: macos)
set -e
cd "$(dirname "$0")/.."
DEVICE="${1:-macos}"
flutter run -d "$DEVICE" \
  --dart-define=BRAND=techgate \
  --dart-define-from-file=env/techgate.env.json
