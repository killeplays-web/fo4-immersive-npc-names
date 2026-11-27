ScriptName GardenOfEden Native Hidden

; Compile-time declaration for INN: only the one Garden of Eden Papyrus Script
; Extender function INN calls. The complete file (GardenOfEden.psc.full)
; references form types the vanilla Base scripts do not define, so Caprica
; cannot import it. The native itself is provided at runtime by
; GardenOfEdenPapyrusExtender.dll.

; # finds findString in sourceString and returns the occurrence count
Int Function StrFind(String sourceString, String findString, int aiStartAt = 0, bool abCaseSensitive = false) native global
