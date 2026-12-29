# LarpMoreBetter 0.9.1: explosion FPS fix

Unofficial build of `larp_runtime.dll` from
[LarpMoreBetter](https://github.com/larp-more-better/larp-more-better) v0.9.1 with two changes.

## Explosion fix

The shader `e99d19aac5b0bcb4` is added to `AUDITED_ALIAS_PIPELINES`.

Without it, FPS drop after explosions or fire and stay low until the game is restarted
([#984](https://github.com/larp-more-better/larp-more-better/issues/984)).

The patch is by [binu3b3](https://github.com/binu3b3), from
[pull request #1142](https://github.com/larp-more-better/larp-more-better/pull/1142). That pull request was closed
without being merged, so this is not an official fix.

## Add-on setting

Version 0.9.1 reports every add-on as not owned. `patches/addon-ids.patch` brings back the setting from v0.8.1 under a new
name, `LARP_ADDON_IDS`: a comma-separated list of store ids. It is empty by default. List only add-ons you have bought.

## TrueKeys pressure meter

With [TrueKeys](https://github.com/FiveNine/truekeys) 0.6.3, the trigger pressure meter (safe drill, throttle) never shows
in LarpMoreBetter 0.9. Before drawing it, TrueKeys compares 19 game functions with the original game. LarpMoreBetter 0.9
replaces one of them, the lock at `0x4B40`, inside `larp.exe`. TrueKeys only knows how 0.8.1 replaced it, so it turns the
meter off.

`patches/truekeys/pressure-meter-lmb-0.9.patch` also accepts the 0.9 replacement, and only that one: the jump has to end
at `cut10_hooks_critical_lock_hook_4b40` in LarpMoreBetter's `larp_hal.dll`. The other 18 functions are still compared.

This is a separate DLL. It does not need the `larp_runtime.dll` above, but TrueKeys itself needs the
[LMB TrueKeys Bridge](https://github.com/nevardasilva/lmb-truekeys-bridge) to start in 0.9.

1. Install TrueKeys 0.6.3 and the bridge first.
2. Close the game and the launcher.
3. In the game folder, keep a copy of `amd_fidelityfx_loader_xbox.dll`, then replace it with the one from the
   `truekeys-0.6.3-pressure-meter` download. Leave `amd_fidelityfx_loader_xbox_original.dll` alone.

To undo it, put the copy back. If the meter still does not show, set `log = on` in `truekeys.ini` and look for lines
with `METER` in `truekeys.log`.

## Build

Another patch, by [xueyinsama](https://github.com/xueyinsama) from
[pull request #520](https://github.com/larp-more-better/larp-more-better/pull/520), only makes the bundled audio library
compile on Windows.

GitHub Actions downloads the original source, applies the files in `patches/` and builds the DLL.
It is under **Actions**, in the latest `build` run, as `larp_runtime-0.9.1-explosion-fix`. The TrueKeys DLL is built the
same way from TrueKeys v0.6.3, as `truekeys-0.6.3-pressure-meter`.

## Use larp_runtime.dll

1. Close the game and the launcher.
2. Put `larp_runtime.dll` in a folder of its own, for example `C:\LMB-Fix`.
3. In `lmb.toml`, under `[overrides]`: `LARP_RUNTIME_DLL = "C:/LMB-Fix/larp_runtime.dll"`

To undo it, restore the previous value or remove the line. For v0.9.1 only.

No game files are included. License: GPL-3.0, like LarpMoreBetter and TrueKeys.
