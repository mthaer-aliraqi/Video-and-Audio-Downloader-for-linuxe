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

echo
echo "Build finished: dist/ydlp-gui/ydlp-gui"
echo
echo "create AppDir folder y/n ?"
read choice

if [ -z "$choice" ] || [ ! "$choice" = "y" ];then
    exit 0
fi


if [ "$choice" = "y" ];then
    echo
    count=0
    for index in 5 4 3 2 1;do
        echo "folders will be created in $index"
        sleep 1
    done
fi

if [ -d "AppDir" ];then
    echo
    echo "folder AppDir is already exist !"
    echo "do you still want to create it y/n ?"
    read confirm

    if [ -z "$confirm" ] || [ ! "$confirm" = "y" ];then
        exit 0
    fi
fi
echo
echo "process started"

# create what needed
mkdir -p "AppDir/usr/bin"
cat > "AppDir/AppRun" <<'EOF'
#!/bin/bash
# مسار مجلد AppDir الحقيقي، مهما كان مكان تشغيل AppImage
HERE="$(dirname "$(readlink -f "$0")")"

# تشغيل البرنامج الرئيسي مع تمرير أي وسيطات
exec "$HERE/usr/bin/ydlp-gui" "$@"
EOF

cat > "AppDir/ydlp-gui.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=YT Downloader
Comment=GUI for yt-dlp
Icon=ydlp-gui
Exec=AppRun
Terminal=false
Categories=AudioVideo;
EOF

# copy LICENSE to path
rm -rf AppDir/usr/share/doc
mkdir -p AppDir/usr/share/doc/ydlp-gui/
# copies the file
cp LICENSE AppDir/usr/share/doc/ydlp-gui/
# copies the folder
cp -r LICENSES AppDir/usr/share/doc/ydlp-gui/

echo
echo "do you want create guide.txt file y/n ?"
read guide_file
if [ "$guide_file" = "y" ] ;then
    cat > "guide.txt" <<'EOF'
    delete this file befor build
    project :
    https://github.com/mthaer-aliraqi/Video-and-Audio-Downloader-for-linuxe

    this is full tree of that project
     .
    ├──  AppDir
    │   ├──  usr
    │   │    └──  bin
    │   │    │   ├──  _internal
    │   │    │   └── 󰡯 ydlp-gui
    │   │    └──  share
    │   │         └──  doc
    │   │             └──  ydlp-gui
    │   │                 └──  LICENSE (copied by build.sh)
    │   │
    │   ├── 󰡯 AppRun
    │   ├──  ydlp-gui.desktop
    │   └──  ydlp-gui.png  (resolution 256x256)
    ├──  scripts
    │   └──  runner.sh
    ├──  build.sh
    ├──  LICENSE
    └──  main.py

    make sure every excutable file can be run with double click
    that includes the ydlp-gui (compiled appimage)
    you have to copy both  _internal , 󰡯 ydlp-gui into AppDir/usr/bin/
EOF

fi

echo
echo "all has done."
