# NixOS Repo CI/Commit Analysis — 2026-12-26 15:38 UTC

## Summary

- **Repo:** /home/stefan-hacks/.config/nixos
- **Branch:** main
- **CI runs analysed:** 134
- **Successes:** 32
- **Failures:** 102
- **Other/cancelled:** 0
- **Date range:** 2026-12-13 → 2026-12-26

## Recent outcomes (last 30)

| Run | Date | Conclusion | Commit | Message |
|-----|------|------------|--------|---------|
| 135 | 2026-12-26 | success | `9aeb0644` | 9aeb064 fix(gnome/evolution): keep evolution.nix gitignored  |
| 134 | 2026-12-26 | failure | `d043d3f1` | d043d3f Auto-commit summary: |
| 133 | 2026-12-26 | success | `79d02c83` | 79d02c8 fix(gnome): reset malformed app-picker-layout |
| 132 | 2026-12-26 | success | `67d5b3d1` | 67d5b3d Auto-commit summary: |
| 131 | 2026-12-26 | success | `a323a08c` | a323a08 Auto-commit summary: |
| 130 | 2026-12-26 | success | `d4477713` | d447771 refactor: replace flatpaks with nixpkgs and remove n |
| 129 | 2026-12-25 | success | `699ce0f0` | 699ce0f refactor(dns): use only Google DNS |
| 128 | 2026-12-25 | success | `05f1443f` | 05f1443 chore(isle): make update-isle.sh fully automatic |
| 127 | 2026-12-25 | success | `22bb6438` | 22bb643 feat(isle): track latest isle release automatically  |
| 126 | 2026-12-25 | success | `b5a1ccb2` | b5a1ccb Auto-commit summary: |
| 125 | 2026-12-25 | success | `5de924b1` | 5de924b Auto-commit summary: |
| 124 | 2026-12-24 | success | `fa3dd789` | fa3dd78 fix(gnome): remove blur-my-shell extension |
| 123 | 2026-12-24 | success | `591e03bb` | 591e03b feat(ghost): enable fprintd for Synaptics 06cb:00f0  |
| 122 | 2026-12-24 | success | `fb69f7ff` | fb69f7f Auto-commit summary: |
| 121 | 2026-12-23 | success | `1cc001f0` | 1cc001f style: normalize module signatures, fix statix repea |
| 120 | 2026-12-23 | success | `9dfcd248` | 9dfcd24 Auto-commit summary: |
| 119 | 2026-12-23 | failure | `b4375210` | b437521 updated |
| 118 | 2026-12-23 | success | `1454d159` | 1454d15 modified luks |
| 117 | 2026-12-23 | success | `e12a57f9` | e12a57f Auto-commit summary: |
| 116 | 2026-12-23 | success | `70a6144c` | 70a6144 Auto-commit summary: |
| 115 | 2026-12-23 | failure | `3ecd92da` | 3ecd92d Auto-commit summary: |
| 114 | 2026-12-23 | success | `f8c1a46a` | f8c1a46 Auto-commit summary: |
| 113 | 2026-12-23 | failure | `bf4de8c2` | bf4de8c updated for amd |
| 112 | 2026-12-22 | failure | `91f33752` | 91f3375 Auto-commit summary: |
| 111 | 2026-12-22 | failure | `0505a529` | 0505a52 feat(kitty): add ctrl+. shortcut for emoji picker |
| 110 | 2026-12-22 | failure | `7042db5d` | 7042db5 Auto-commit summary: |
| 109 | 2026-12-21 | failure | `bfc434cf` | bfc434c Auto-commit summary: |
| 108 | 2026-12-21 | failure | `a514f711` | a514f71 feat: add upstream isle via Home Manager module |
| 107 | 2026-12-21 | success | `8684e745` | 8684e74 chore: remove isle from NixOS flake, use upstream in |
| 106 | 2026-12-21 | failure | `678796c1` | 678796c Auto-commit summary: |

## Failure categories observed

| Category | Count (sampled) | Typical root cause | Representative run |
|----------|-----------------|--------------------|--------------------|
| Gitignored file referenced by flake | ~15+ | `home/gnome/evolution.nix` imported in committed `gnome/default.nix` but not tracked by Git. Nix flakes refuse to copy gitignored files. | 51947844920 (2026-12-26) |
| Isle build failure (ggml Vulkan link) | ~25+ | `isle-whisper` fails to link against Vulkan/ggml shader symbols in CI runner (no GPU, but ggml-vulkan compiled in). | 51294439751 (2026-12-23) |
| Store path mutation during eval | ~5 | Files modified while `nix flake check` was reading them (generator or editor race). | 51381626270 (2026-12-23) |
| Auto-commit summary noise | ~40+ | Many "Auto-commit summary:" commits pushed without local `nix flake check`; often contain partially migrated state or formatting drift. | multiple |
| Kanata/easyeffects/dconf eval errors | ~10 | Generated dconf values malformed after package migrations; repeated keys; module signature mismatches. | 111, 105, 104 etc. |

## Success pattern

All recent successes follow the same gate:
1. Edit with explicit tool chain: `alejandra`, `deadnix`, `statix`, `nix flake check`.
2. Run the pre-commit hook to normalise generated `home/gnome/*` files.
3. Only push after local `nix flake check` passes.

## Key learnings

1. **Gitignored files cannot be imported via relative path in a flake.**
   Nix copies the flake source tree and only includes tracked files. A relative import of a gitignored file fails both locally and in CI with "Path ... is not tracked by Git".
   - Fix: remove the relative import from the committed aggregator and load the file conditionally via absolute path + `builtins.pathExists` in the host-specific module.

2. **Generated files must have a post-generation cleanup step.**
   `nix-my-gnome` regenerates `home/gnome/default.nix` with `./evolution.nix` each time. A pre-commit hook (run as part of `nfmt`) is the only reliable way to keep the import out of git.

3. **Verify nixpkgs attributes before editing.**
   `cine`, `impression`, `resources` exist in nixpkgs; assuming absence based on memory or a quick grep wastes a rebuild. Use `nix search nixpkgs <name>`.

4. **Package migrations require dconf cleanup in lockstep.**
   Moving apps from Flatpak to native nixpkgs leaves stale `.desktop` IDs, portal mappings, and notification blocks in generated `home/gnome/*.nix`. These cause silent misconfig or HM activation failures.

5. **Fingerprint unlock + Blur My Shell interaction.**
   On HP EliteBook 840/845 G8 with Synaptics `06cb:00f0`, fingerprint unlock can leave mouse clicks non-functional while motion/scroll work. Removing Blur My Shell fixes it.

6. **Isle auto-update should use `git ls-remote` not GitHub API.**
   `api.github.com` rate-limits `nix flake update`. Query tags with `git ls-remote --tags --refs` and update `flake.nix` + `flake.lock` together.

7. **CI runners can fail on GPU-linked Rust builds even when local builds succeed.**
   `isle-whisper` linked Vulkan/ggml; the CI runner lacks the GPU but the build still tried to compile Vulkan paths and failed on missing shader symbols. Consider disabling Vulkan in the derivation for the `minimal` host or marking the package as x86_64-linux only with a supported GPU runtime.

8. **`nix flake check` must be the last gate before push.**
   Many failures were pushed because the auto-commit workflow did not enforce a full flake check. Every commit should pass `nix flake check` locally or in CI before being merged to main.

## Action items

- [x] Fix evolution.nix gitignored import (commit 9aeb064).
- [x] Reset malformed `app-picker-layout` (commit 79d02c8).
- [x] Remove nix-flatpak and migrate desktop apps to nixpkgs (commit d447771).
- [x] Pin isle to latest release and add auto-update script (commit 05f1443).
- [ ] Stabilise isle build on minimal host (Vulkan/ggml linking).
- [ ] Audit remaining "Auto-commit summary:" commits for partial states.
- [ ] Update skills with these learnings.
