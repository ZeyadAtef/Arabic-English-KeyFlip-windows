# KeyFlip for Windows 🚀

A lightweight AutoHotkey v2 script that fixes text typed using the wrong Arabic or English keyboard layout with one shortcut.

## Features

- Arabic ↔ English text conversion using Arabic 101 and US keyboard mappings.
- Automatic switching between Arabic (Egypt) and English (US), when those input profiles are installed.
- Support for many Shift symbols and Arabic diacritics, with best-effort Caps Lock handling.
- Runs in the background and works offline.
- Attempts to restore the clipboard after conversion.

## Quick start

1. Install [AutoHotkey v2](https://www.autohotkey.com/).
2. [Download KeyFlip.ahk](https://raw.githubusercontent.com/ZeyadAtef/KeyFlip/main/KeyFlip.ahk) (save the file with the `.ahk` extension).
3. Double-click `KeyFlip.ahk` to start it.
4. Select mistyped text and press **Ctrl + Alt + K**.

| Before | After |
| --- | --- |
| `fw dh ul` | بص يا عم |
| `اثممخ` | `hello` |

## Start automatically with Windows

Press **Win + R**, enter `shell:startup`, and place a shortcut to `KeyFlip.ahk` in the folder that opens.

To stop the script, right-click its AutoHotkey tray icon and choose **Exit**.

## Requirements and limitations

- Windows with AutoHotkey v2 installed.
- Add **Arabic (Egypt)** with the Arabic 101 keyboard and **English (United States)** with the US keyboard in Windows language settings.
- Conversion is based on keyboard positions, not translation or spell checking.
- Mixed-language text, ambiguous punctuation, and the original Caps Lock state cannot always be recovered accurately.
- Applications that restrict clipboard operations or input simulation may not work reliably. Keyboard switching depends on the active application and installed profiles.
- This version has not been independently runtime-tested on Windows in the packaging environment.

## Inspiration

Inspired by Mohamed Farouk's keyboard layout correction tool for macOS.

## Contributing

Issues, suggestions and pull requests are welcome.

## Author

[Zeyad Atef](https://github.com/ZeyadAtef)

## License

MIT — see [LICENSE](LICENSE).
