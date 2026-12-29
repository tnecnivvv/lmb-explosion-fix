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

## Build

Another patch, by [xueyinsama](https://github.com/xueyinsama) from
[pull request #520](https://github.com/larp-more-better/larp-more-better/pull/520), only makes the bundled audio library
compile on Windows.

GitHub Actions downloads the original source, applies the files in `patches/` and builds the DLL.
It is under **Actions**, in the latest `build` run, as `larp_runtime-0.9.1-explosion-fix`.

## Use

1. Close the game and the launcher.
2. Put `larp_runtime.dll` in a folder of its own, for example `C:\LMB-Fix`.
3. In `lmb.toml`, under `[overrides]`: `LARP_RUNTIME_DLL = "C:/LMB-Fix/larp_runtime.dll"`

To undo it, restore the previous value or remove the line. For v0.9.1 only.

No game files are included. License: GPL-3.0, like LarpMoreBetter.
