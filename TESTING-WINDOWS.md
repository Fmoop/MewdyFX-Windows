# Native Windows x64 validation

Adapted from the original MewdyFX repository's TESTING-WINDOWS.md. Developer-reported tests by FMooP on 16 December 2026.

Build 1040 initially passed 10 functional checks (detection, insert loading, 11 UI pages, 8 DSP engines, ROUTE, GLOBAL, INIT Board, preset save/reload and project retention). The developer subsequently identified a rendering issue affecting three GLOBAL controls. The desktop skin hotfix was then confirmed working; the DSP binaries and all 61 animation frames remained unchanged.

## 1.0.1041 RC1

The versioned Windows package was separately confirmed in native MPC Desktop 3.11.0 on Windows 11 x64. The DSP binaries still report Build 1040. No ARM hardware test of the RC1 package is claimed.

| Final RC1 functional check | Result |
| --- | --- |
| Plugin detection and loading | PASS |
| All 11 UI pages | PASS |
| DELAY L DIV operation and visibility | PASS |
| DELAY R DIV operation and visibility | PASS |
| MOD DIV operation and visibility | PASS |
| All three controls remain visible after changing pages | PASS |
| All eight DSP engines | PASS |
| INIT Board recall | PASS |
| Preset save and reload | PASS |
| MPC project state retention | PASS |

10/10 PASS; no additional notes reported. These are author-reported functional tests, not a separately measured CPU benchmark, automation-specific test, exhaustive division-by-division test or long-duration stress test.

Standalone device records remain in the original [MewdyFX repository](https://github.com/Fmoop/MewdyFX/blob/main/tested.json).

