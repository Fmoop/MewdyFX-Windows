# MewdyFX for Windows by FMooP

Free closed-source stereo multi-FX for MPC Desktop on Windows x64. Eight blocks, 46 effect models, 322 parameter positions, touch-friendly interface and flexible routing.

## Windows maintenance release: 1.0.1041 RC1

Fixes visibility of DELAY L DIV, DELAY R DIV and MOD DIV on GLOBAL. Preserves all 61 animation frames, the original Build 1040 DSP binaries, plugin UID MwF2 and preset/project state format. This is a package-only skin update and remains a pre-release.

Developer-reported native testing on Windows 11 x64 / MPC Desktop 3.11.0: 10/10 functional checks passed on 16 December 2026. See [TESTING-WINDOWS.md](TESTING-WINDOWS.md). No new CPU, long-duration or automation-specific benchmark is claimed.

**[Download MewdyFX 1.0.1041 RC1 for Windows x64](https://github.com/Fmoop/MewdyFX-Windows/releases/download/v1.0.1041-rc1/MewdyFX-1041-Windows-x64-RC1.zip)** (28,276,535 bytes). GitHub's published SHA-256 and size match the original RC1 asset; independent downloaded-file verification can be performed with [Verify-Migration.ps1](Verify-Migration.ps1).

[Windows RC1 release](https://github.com/Fmoop/MewdyFX-Windows/releases/tag/v1.0.1041-rc1) · [SHA-256](SHA256SUMS.txt)

## Installation

Close MPC Desktop. Back up your projects, presets and current plugin folder. Move the old plugin folder outside all search paths. Extract the Windows ZIP into `Documents\MPC 3\VST2 Plugins\` under the actual Windows Documents folder. Keep the entire plugin folder together, including shared ARM files. Reopen MPC and use Tools → Rescan 'External' Plugins if needed. The DLL is unsigned. Keep only one version installed; this is an MPC external plugin, not VST3. Test on a copy of your project. To roll back, restore your backed-up Build 1040 installation.

## MPC and Force standalone

This repository is Windows-only and is not an OpenMPC catalog repository. For standalone hardware use [MewdyFX 1.0.1040](https://github.com/Fmoop/MewdyFX/releases/tag/v1.0.1040) in the original repository. Do not install the Windows maintenance package on standalone hardware.

## Support and license

Use [GitHub Issues](https://github.com/Fmoop/MewdyFX-Windows/issues) for Windows-specific issues. Include OS, MPC version, plugin version and reproduction steps; exclude serial numbers and private projects.

[Freeware terms](LICENSE.txt) · [Third-party notices](NOTICES.md). The source code remains private. Independent community software.
