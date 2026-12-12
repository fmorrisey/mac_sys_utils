# Fallout 4 mods (Wine / D3DMetal, Metal wrapper)

Same installer as Skyrim, different manifest:

```
./skyrim_mods/skymod.py --manifest fallout4_mods/mods.json status|install|verify|order|plugins|res
~/.local/bin/nxm-fetch.py --batch [--dry-run] fallout4      # Nexus Premium: fetch every file_id, then install --all
```

`mods.json` carries the game-specific names the installer needs (`game_exe`,
`launcher_exe`, `loader_exe` = `f4se_loader.exe`, `prefs_ini`, `nexus_domain`),
so `skymod.py` itself stays game-agnostic; without `--manifest` it is still the
Skyrim tool. Downloads land in `~/Games/Fallout 4 Mods/downloads`, state in
`~/Games/Fallout 4 Mods/state`, `nxm://fallout4/...` links route here too.

## What is in the set (2026-12-11, game 1.11.240 "Anniversary", all six DLC)

| Layer | Mods |
|---|---|
| Engine | F4SE 0.7.9 (Steam's Play button launches it: `Fallout4Launcher.exe` is swapped for `f4se_loader.exe`, original in `state/backup/skse/`), Address Library 1.11.240, High FPS Physics Fix 0.8.23, Mod Configuration Menu 1.11.240 |
| Fixes / performance | Unofficial Fallout 4 Patch 2.2.2a, Previsibines Repair Pack 81.11 Full + Update (loads last), Insignificant Object Remover |
| Visuals | Vivid Fallout AIO "Best Choice", Vivid Weathers 2.23 |
| Quality of life | Extended Dialogue Interface 1.11.240, FallUI Inventory / HUD / Map, Faster Terminal Displays 20x, Everyone's Best Friend |
| Optional (off) | Pip-Boy Flashlight, Lowered Weapons — `enabled: true` + `install` to add |

Left out on purpose: Buffout 4 NG (no 1.11.240 build as of Oct 2026), ENB and
the Fallout 4 Upscaler (hook `d3d11.dll`, which under D3DMetal is Apple's shim),
ELFX (edits interior cells, which undoes PRP's previs there), FAR (removed from
Nexus).

INI (Fallout4Prefs.ini, backups beside it): `iVolumetricLightingQuality` 3 → 1,
`fShadowDistance` 20000 → 10000. `Fallout4Custom.ini` already had the
`[Archive] bInvalidateOlderFiles=1` / `sResourceDataDirsFinal=` pair mods need.
With the launcher swapped, the Bethesda launcher no longer rewrites the INIs;
`skymod.py --manifest fallout4_mods/mods.json res` sets the resolution.

## Wine notes

- F4SE and its plugins work under Wine as on Windows; nothing is preloaded via
  `winhttp.dll`, so no DLL override is needed.
- `sD3DDevice` reads "NVIDIA GeForce 6800" (what D3DMetal reports). Keep
  `bNVFlexEnable=0` (weapon debris) — it is NVIDIA-only and crashes elsewhere.
- If every D3D11 game in the bottle dies at start with exit code 0xC0000005, check
  the bottle's `lib/wine/x86_64-windows/d3d11.dll` against its D3DMetal framework
  (2026-12-11: a January-2025 shim next to an October-2026 framework).
