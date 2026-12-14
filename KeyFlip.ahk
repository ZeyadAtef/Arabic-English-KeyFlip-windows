#Requires AutoHotkey v2.0
#SingleInstance Force

^!k:: {
    saved := ClipboardAll()
    try {
        A_Clipboard := ""
        Send "^c"
        if !ClipWait(0.8)
            return
        original := A_Clipboard
        arabic := RegExMatch(original, "[\x{0621}-\x{0652}\x{060C}\x{061B}\x{061F}]")
        mapping := Map()
        mapping.CaseSense := "On"
        mapping["``"] := "ذ"
        mapping["q"] := "ض"
        mapping["w"] := "ص"
        mapping["e"] := "ث"
        mapping["r"] := "ق"
        mapping["t"] := "ف"
        mapping["y"] := "غ"
        mapping["u"] := "ع"
        mapping["i"] := "ه"
        mapping["o"] := "خ"
        mapping["p"] := "ح"
        mapping["["] := "ج"
        mapping["]"] := "د"
        mapping["a"] := "ش"
        mapping["s"] := "س"
        mapping["d"] := "ي"
        mapping["f"] := "ب"
        mapping["g"] := "ل"
        mapping["h"] := "ا"
        mapping["j"] := "ت"
        mapping["k"] := "ن"
        mapping["l"] := "م"
        mapping[";"] := "ك"
        mapping["'"] := "ط"
        mapping["z"] := "ئ"
        mapping["x"] := "ء"
        mapping["c"] := "ؤ"
        mapping["v"] := "ر"
        mapping["b"] := "لا"
        mapping["n"] := "ى"
        mapping["m"] := "ة"
        mapping[","] := "و"
        mapping["."] := "ز"
        mapping["/"] := "ظ"
        mapping["\"] := "\"
        mapping["~"] := "ّ"
        mapping["Q"] := "َ"
        mapping["W"] := "ً"
        mapping["E"] := "ُ"
        mapping["R"] := "ٌ"
        mapping["T"] := "لإ"
        mapping["Y"] := "إ"
        mapping["U"] := "‘"
        mapping["I"] := "÷"
        mapping["O"] := "×"
        mapping["P"] := "؛"
        mapping["{"] := "<"
        mapping["}"] := ">"
        mapping["A"] := "ِ"
        mapping["S"] := "ٍ"
        mapping["D"] := "]"
        mapping["F"] := "["
        mapping["G"] := "لأ"
        mapping["H"] := "أ"
        mapping["J"] := "ـ"
        mapping["K"] := "،"
        mapping["L"] := "/"
        mapping[":"] := ":"
        mapping["`""] := "`""
        mapping["Z"] := "~"
        mapping["X"] := "ْ"
        mapping["C"] := "}"
        mapping["V"] := "{"
        mapping["B"] := "لآ"
        mapping["N"] := "آ"
        mapping["M"] := "’"
        mapping["<"] := ","
        mapping[">"] := "."
        mapping["?"] := "؟"
        mapping["|"] := "|"
        mapping["("] := ")"
        mapping[")"] := "("
        if arabic {
            reverse := Map()
            reverse.CaseSense := "On"
            for key, value in mapping
                reverse[value] := key
            mapping := reverse
        }
        result := ""
        pos := 1
        while pos <= StrLen(original) {
            ch := SubStr(original, pos, 1)
            pair := SubStr(original, pos, 2)
            if arabic && StrLen(pair) = 2 && mapping.Has(pair)
                ch := pair
            converted := mapping.Has(ch) ? mapping[ch] : ch
            if arabic && GetKeyState("CapsLock", "T") && RegExMatch(converted, "^[a-z]$")
                converted := StrUpper(converted)
            result .= converted
            pos += StrLen(ch)
        }
        if result = original
            return
        A_Clipboard := result
        Send "^v"
        Sleep 300
        ; Select the installed input profile by language ID (Egypt or US).
        targetLang := arabic ? 0x0409 : 0x0C01
        count := DllCall("GetKeyboardLayoutList", "Int", 0, "Ptr", 0, "Int")
        layouts := Buffer(count * A_PtrSize, 0)
        layout := 0
        if count > 0 {
            count := DllCall("GetKeyboardLayoutList", "Int", count, "Ptr", layouts.Ptr, "Int")
            Loop count {
                candidate := NumGet(layouts, (A_Index - 1) * A_PtrSize, "Ptr")
                if (candidate & 0xFFFF) = targetLang {
                    layout := candidate
                    break
                }
            }
        }
        if layout {
            try PostMessage(0x50, 0, layout, , "A")
        } else {
            TrayTip("Add Arabic (Egypt) and English (United States) in Windows language settings.", "LayoutFix")
        }
    } finally {
        A_Clipboard := saved
    }
}
