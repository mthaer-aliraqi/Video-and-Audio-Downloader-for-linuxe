# Third-Party Licenses

This project uses the following third-party components. Each keeps its own license.

## Bundled in the AppImage

| Component | License | Source |
|---|---|---|
| PySide6 / Shiboken6 | LGPL-3.0 | https://wiki.qt.io/Qt_for_Python |
| Qt 6 | LGPL-3.0 | https://www.qt.io/ |
| Python | PSF-2.0 | https://www.python.org/ |
| PyInstaller bootloader | GPL-2.0 with bundling exception | https://github.com/pyinstaller/pyinstaller |
| GTK 3, GLib, Pango, GdkPixbuf | LGPL-2.1 or later | https://www.gtk.org/ |
| Cairo | LGPL-2.1 or MPL-1.1 | https://www.cairographics.org/ |
| HarfBuzz, libxml2 | MIT | https://harfbuzz.github.io/ |
| FreeType | FTL or GPL-2.0 | https://freetype.org/ |
| libpng | libpng License | http://www.libpng.org/ |
| zlib | zlib License | https://zlib.net/ |
| OpenSSL 3 | Apache-2.0 | https://www.openssl.org/ |
| libstdc++ | GPL-3.0 with GCC Runtime Library Exception | https://gcc.gnu.org/ |
| ICU | Unicode License | https://icu.unicode.org/ |
| SQLite | Public domain | https://www.sqlite.org/ |

LGPL components are dynamically linked. You may replace them with your own compatible builds. The full license texts are in `licenses/`.

## Used at runtime (not bundled)

| Component | License | Source |
|---|---|---|
| yt-dlp | Unlicense | https://github.com/yt-dlp/yt-dlp |
| ffmpeg (system install) | LGPL/GPL | https://ffmpeg.org/ |
| deno (system install) | MIT | https://deno.com/ |

## Source code availability

The source code for this application is in this repository. For the source of LGPL components, see the links above.

This file is informational and is not legal advice.
