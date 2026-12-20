# YT Downloader GUI

A simple desktop GUI for [yt-dlp](https://github.com/yt-dlp/yt-dlp), built with PySide6. It downloads videos or audio from a link into a folder you choose.

## TL;DR

- Paste a video link, choose a folder, pick Video or Audio, choose a quality, and click **start download**.
- Requires `ffmpeg` and `deno` installed on your system.
- Linux only, tested on CachyOS (Arch-based).

---

## Features

- Download video (144p to 1080p) or audio (20 to 245 kbps MP3).
- Arabic and English interface, switchable at the top of the window.
- Live terminal output showing yt-dlp progress.
- Cancel button that stops the download and its child processes.
- Automatically installs `yt-dlp` into a private virtual environment (`~/.venv`) if missing.

## Requirements

### To run from source

| Requirement | Purpose | Install (Arch / CachyOS) |
|---|---|---|
| Python 3.10+ | Runs the GUI | `sudo pacman -S python` |
| python-venv | Creates the virtual environment | `sudo pacman -S python` (included) |
| Bash | Runs `scripts/runner.sh` | Preinstalled |
| PySide6 | Qt GUI library | `pip install PySide6` |
| yt-dlp | Downloads media (auto-installed if missing) | `pip install "yt-dlp[default]"` |
| ffmpeg | Merges video and audio, converts to MP3 | `sudo pacman -S ffmpeg` |
| deno | JavaScript runtime used by yt-dlp | `sudo pacman -S deno` |

### To build the executable

| Requirement | Purpose |
|---|---|
| PyInstaller | Packages the app into `dist/ydlp-gui/` |
| PySide6 | Bundled into the build |

### To build the AppImage

you can browse guide/index.html
it will help build app_image

| Requirement | Purpose | Install |
|---|---|---|
| appimagetool | Creates the `.AppImage` file | `paru -S appimagetool-bin` |
| fuse2 | Runs AppImage files | `sudo pacman -S fuse2` |
| ImageMagick (optional) | Creates a placeholder icon | `sudo pacman -S imagemagick` |

Install the runtime tools in one command:

```bash
sudo pacman -S ffmpeg deno python
```

---

## Usage

### Run from source

```bash
git clone https://github.com/USERNAME/yt-dlp-gui.git
cd yt-dlp-gui
python3 main.py
```

### Build the executable

```bash
bash build.sh
./dist/ydlp-gui/ydlp-gui
```

Share the whole `dist/ydlp-gui/` folder, not just the executable, because it needs the `_internal/` folder.

### Build the AppImage

```bash
bash build.sh
mkdir -p AppDir/usr/bin
cp -r dist/ydlp-gui/* AppDir/usr/bin/
cp appimage/AppRun appimage/ydlp-gui.desktop appimage/ydlp-gui.png AppDir/
ARCH=x86_64 appimagetool AppDir ydlp-gui-x86_64.AppImage
```

---

## Project Structure

```text
yt-dlp-gui/
├── README.md
├── LICENSE
├── main.py              # GUI application
├── build.sh             # Build script (PyInstaller)
├── scripts/
│   └── runner.sh        # Runs yt-dlp, ffmpeg, and deno checks
└── appimage/
    ├── AppRun           # AppImage entry point
    ├── ydlp-gui.desktop # Desktop menu entry
    └── ydlp-gui.png     # Application icon
```

---

## ملخص عربي

### الخلاصة

- التطبيق واجهة رسومية لتحميل الفيديو أو الصوت من الروابط باستخدام `yt-dlp`.
- ألصق الرابط، اختر المجلد والنوع والجودة، ثم اضغط **بدء التنزيل**.
- يحتاج إلى `ffmpeg` و`deno` مثبتين على النظام.
- يعمل على Linux، وجُرّب على CachyOS.

### المتطلبات

- Python 3.10 أو أحدث.
- PySide6 لواجهة الرسوميات.
- yt-dlp، ويُثبَّت تلقائياً إذا كان غير موجود.
- ffmpeg لدمج الفيديو والصوت وتحويل الملفات.
- deno كبيئة تشغيل JavaScript يحتاجها yt-dlp.

تثبيت الأدوات على Arch أو CachyOS:

```bash
sudo pacman -S ffmpeg deno python
```

### التشغيل

```bash
python3 main.py
```

### البناء

```bash
bash build.sh
```

---

## Disclaimer

This app is an independent GUI for yt-dlp and is not affiliated with YouTube, yt-dlp, or any platform. You are solely responsible for how you use this tool and for complying with all applicable laws and platform terms of service. The developer does not condone or support any unlawful, unethical, or religiously prohibited (haram) use, including copyright infringement or downloading content without permission.

The software is provided "as is", without warranty of any kind. The developer is not responsible for any damage to software, hardware, or data, nor for any legal consequences arising from your use of this tool.

---

## License

This project is MIT licensed. See [LICENSE](LICENSE).

Third-party components bundled in the AppImage keep their own licenses. See [THIRD_PARTY_LICENSES.md](THIRD_PARTY_LICENSES.md).
