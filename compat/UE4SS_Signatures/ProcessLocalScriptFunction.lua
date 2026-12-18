-- Serpent's Gaze (UE 5.8): ProcessLocalScriptFunction override.
--
-- UE4SS v4.0.0-40's generic resolver counts the third CALL in ProcessInternal.
-- In this build that resolves to 0x14150A790, a helper with a one-argument ABI,
-- rather than the Blueprint bytecode interpreter.  Detouring it as
-- void(UObject*, FFrame&, void*) crashes during startup.
--
-- This signature uniquely matches the actual interpreter entry point at
-- NinjaGarden-Win64-Shipping.exe+0x15FD760.  It has the expected FFrame::Code
-- read (+0x20), EX_Return (0x04) test, and GNatives dispatch-table setup.

function Register()
    return "48 89 5C 24 20 55 56 57 41 54 41 57 48 83 EC 70 48 8B 05 ?? ?? ?? ?? 48 33 C4 48 89 44 24 60 48 8B 42 20 4C 8D 7A 18 48 8B 6A 10 4C 8D 25 ?? ?? ?? ??"
end

function OnMatchFound(MatchAddress)
    return MatchAddress
end
