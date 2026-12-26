# YT Downloader GUI

A simple desktop GUI for [yt-dlp](https://github.com/yt-dlp/yt-dlp), built with PySide6. It downloads videos or audio from a link into a folder you choose.

## TL;DR

- Download the release AppImage file , then set it excutable.
- Paste a video link, choose a folder, pick Video or Audio, choose a quality, and click **start download**.
- Requires `ffmpeg` and `deno` installed on your system.
- Supports Linux only, tested on CachyOS (Arch-based).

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

you can browse [Guide_HTML](guide/index.html) in your browser
it will help build app_image

| Requirement | Purpose | Install |
|---|---|---|
| appimagetool | Creates the `.AppImage` file | `paru -S appimagetool-bin` |
| fuse2 | Runs AppImage files | `sudo pacman -S fuse2` |

Install the runtime tools in one command:

```bash
sudo pacman -S ffmpeg deno python
```

---

## ملخص عربي

### الخلاصة

- التطبيق واجهة رسومية لتحميل الفيديو أو الصوت من الروابط باستخدام `yt-dlp`.
- ثبت البرنامج بصيغة *AppImage* , ثم اجعله قابل للتشغيل.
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

---

## Disclaimer

This app is an independent GUI for yt-dlp and is not affiliated with YouTube, yt-dlp, or any platform. You are solely responsible for how you use this tool and for complying with all applicable laws and platform terms of service. The developer does not condone or support any unlawful, unethical, or religiously prohibited (haram) use, including copyright infringement or downloading content without permission.

The software is provided "as is", without warranty of any kind. The developer is not responsible for any damage to software, hardware, or data, nor for any legal consequences arising from your use of this tool.

---
## اخلاء المسؤولية

هذا التطبيق واجهة رسومية مستقلة لأداة yt-dlp، وليس له أي ارتباط بـ YouTube أو yt-dlp أو أي منصة أخرى. أنت وحدك المسؤول عن طريقة استخدامك لهذه الأداة، وعن الالتزام بجميع القوانين المعمول بها وشروط الخدمة الخاصة بالمنصات. ولا يؤيد المطوّر أي استخدام غير قانوني أو غير أخلاقي أو محرّم شرعاً (حرام)، بما في ذلك انتهاك حقوق النشر أو تحميل محتوى دون إذن.

البرنامج مُقدَّم "كما هو" دون أي ضمان من أي نوع. ولا يتحمل المطوّر أي مسؤولية عن أي ضرر يلحق بالبرنامج أو الأجهزة أو البيانات، ولا عن أي عواقب قانونية تنتج عن استخدامك لهذه الأداة.

---

## License

This project is MIT licensed. See [LICENSE](LICENSE).

Third-party components bundled in the AppImage keep their own licenses. See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).
