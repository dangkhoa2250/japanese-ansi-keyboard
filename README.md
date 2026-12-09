# Japanese input on a US ANSI (101/104) keyboard

AutoHotkey v2 script for Windows that makes a US ANSI keyboard (e.g. HHKB) usable with Japanese IME, which normally expects the JIS (106/109) layout.

## What it does

- Symbol keys (`` ` 1-0 - = [ ] \ ; ' `` with and without Shift) output the US-ANSI characters while Japanese IME is on. For example, Shift+2 gives `@`.
- Ctrl+Space sends 英数 (VK_DBE_ALPHANUMERIC) to switch the IME to alphanumeric input.
- On a JIS laptop, the 変換 key acts as Left Ctrl while held.

## Install (Windows)

1. Install AutoHotkey v2:
   `winget install --id AutoHotkey.AutoHotkey -e`
2. Run `hhkb_ansi_symbols.ahk` (double-click). A tray icon means it is running.
3. To start it at login: press `Win+R`, type `shell:startup`, and put a shortcut to `hhkb_ansi_symbols.ahk` in that folder.

## Notes

- Some mappings were tested on Windows 11 with the Microsoft Japanese IME. The 変換 key on the laptop did not reach AutoHotkey's hook in testing, so that mapping may not work on every laptop.
- Ctrl+Space behavior depends on the IME honoring VK_DBE_ALPHANUMERIC.
- Commas, periods, and hyphens are not remapped, so they may behave differently in IME romaji mode.

## Optional: `hhkb.ahk` (swap Win and Alt)

`hhkb.ahk` swaps Left Win with Left Alt and Right Win with Right Alt, so the modifiers sit in Mac-style positions (Cmd/Option). Run it alongside `hhkb_ansi_symbols.ahk` if you want that layout.
