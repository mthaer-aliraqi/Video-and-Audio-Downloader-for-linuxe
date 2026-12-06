#!/bin/bash

# يوقف السكربت عند أي خطأ
set -e

# الانتقال إلى مجلد المشروع مهما كان مكان التشغيل
cd "$(dirname "$0")"

VENV=".build-venv"

# 1) إنشاء البيئة إذا لم تكن موجودة، أو إعادة إنشائها إذا كانت تالفة
if [ ! -x "$VENV/bin/python" ]; then
    rm -rf "$VENV"
    python3 -m venv "$VENV"
fi

# 2) تحديث وتثبيت الأدوات داخل البيئة فقط
# update libs
"$VENV/bin/python" -m pip install --upgrade pip pyinstaller PySide6

# 3) البناء
# --onedir        : مجلد واحد يحوي التطبيق والمكتبات
# --name          : اسم الملف التنفيذي الناتج
# --add-data      : تضمين runner.sh داخل المجلد scripts في الحزمة
# --clean         : حذف الكاش القديم قبل البناء
# --noconfirm     : عدم السؤال عن الكتابة فوق الملفات القديمة
"$VENV/bin/python" -m PyInstaller --noconfirm --clean \
    --onedir \
    --name ydlp-gui \
    --add-data "scripts/runner.sh:scripts" \
    main.py

echo "Build finished: dist/ydlp-gui/ydlp-gui"