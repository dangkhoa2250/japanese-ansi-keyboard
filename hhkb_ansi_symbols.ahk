#Requires AutoHotkey v2.0
#SingleInstance Force
; ANSI (HHKB 101/104) symbol fix for Windows Japanese (106/109) layout.
; Windows keeps the JIS layout active while Japanese IME is on, so symbol keys
; produce JIS characters. This script types the US-ANSI character for each key.
; Format: scancode => [unshifted, shifted]
; Letters, digits, and , . / are identical on both layouts and are not remapped.
keys := Map(
    "SC029", ["``", "~"],   ; `
    "SC002", ["1", "!"],
    "SC003", ["2", "@"],
    "SC004", ["3", "#"],
    "SC005", ["4", "$"],
    "SC006", ["5", "%"],
    "SC007", ["6", "^"],
    "SC008", ["7", "&"],
    "SC009", ["8", "*"],
    "SC00A", ["9", "("],
    "SC00B", ["0", ")"],
    "SC00C", ["-", "_"],
    "SC00D", ["=", "+"],
    "SC01A", ["[", "{"],
    "SC01B", ["]", "}"],
    "SC02B", ["\", "|"],
    "SC027", [";", ":"],
    "SC028", ["'", '"']
)

; HHKB: Ctrl+Space sends 英数 (VK_DBE_ALPHANUMERIC = 0xF0) to switch IME to alphanumeric input.
$^Space::Send "{vkF0}"

; 変換 key (JIS laptop keyboard, scancode 79) acts as Left Ctrl while held.
*SC079::Send "{LCtrl down}"
*SC079 up::Send "{LCtrl up}"

; Separate hotkeys for unshifted and shifted presses (an unmodified hotkey
; does not reliably fire while Shift is held).
for sc, pair in keys {
    Hotkey("$" sc, Remap.Bind(sc, pair[1], false))
    Hotkey("$+" sc, Remap.Bind(sc, pair[2], true))
}

Remap(sc, ch, shifted, *) {
    ; Ctrl/Alt/Win combos pass through unchanged (shortcuts, Alt+` etc.)
    if GetKeyState("Ctrl", "P") || GetKeyState("Alt", "P") || GetKeyState("LWin", "P") || GetKeyState("RWin", "P") {
        Send "{Blind}{" sc "}"
        return
    }
    ; Ignore the unshifted variant when Shift is held; the shifted hotkey handles it.
    if !shifted && GetKeyState("Shift", "P")
        return
    SendText ch
}
