# AeroDwindle

<img src="./resources/Assets.xcassets/AppIcon.appiconset/icon.png" width="32%" align="right">

AeroDwindle is a personal fork of [AeroSpace](https://github.com/nikitabobko/AeroSpace) focused on bringing a Hyprland-style `dwindle` tiling workflow to macOS.

The fork keeps AeroSpace's macOS window-management engine, CLI-first workflow, workspace model, and plain-text TOML configuration. The main difference is the tiling behavior: new windows can split the focused window recursively, ratios can be adjusted with `resize`, and `split horizontal|vertical|opposite` can preselect the direction of the next dwindle split.

This is not an official AeroSpace release.

## What This Fork Changes

- Adds `dwindle` as a root/container layout.
- Allows `default-root-container-layout = 'dwindle'`.
- Makes new windows split the focused or most-recent dwindle leaf instead of always joining the root row/column.
- Makes dwindle honor adaptive weights, so split ratios persist through layout.
- Extends `resize` to work on dwindle splits.
- Uses `split horizontal|vertical|opposite` as a dwindle preselection mechanism for the next window.

The app bundle and CLI currently keep the upstream names, `AeroSpace.app` and `aerospace`, for compatibility while the fork is still experimental.

## Quick Config

Use dwindle by default:

```toml
default-root-container-layout = 'dwindle'
default-root-container-orientation = 'horizontal'
```

Useful bindings:

```toml
[mode.main.binding]
alt-equal = 'resize smart +50'
alt-minus = 'resize smart -50'
alt-backslash = 'split horizontal'
alt-shift-backslash = 'split vertical'
```

Runtime commands:

```bash
aerospace layout dwindle --root
aerospace split vertical
aerospace resize smart +50
```

## Status

Experimental fork. It is intended for personal daily testing first.

Implemented:

- Basic dwindle layout engine.
- Dwindle parser/config/CLI support.
- Focused-window split insertion.
- Ratio support through existing adaptive weights.
- Split direction preselection through the existing `split` command.
- Regression tests for layout insertion, ratios, resize, and split preselection.

Not yet implemented:

- Full Hyprland feature parity.
- Dedicated `splitratio`, `togglesplit`, or `preselect` command names.
- Upstream-quality documentation site generation for all new behavior.
- Product rename at bundle id / executable level.

## Upstream Credit

AeroDwindle is based on [AeroSpace](https://github.com/nikitabobko/AeroSpace), created and maintained by Nikita Bobko and contributors.

Most of the macOS accessibility integration, workspace model, command parser, configuration system, and original documentation come from AeroSpace. This fork exists because AeroSpace's engine is a strong base, while this branch experiments with a dwindle layout closer to the behavior some Hyprland users expect.

Please refer to upstream AeroSpace for the original project:

- [AeroSpace repository](https://github.com/nikitabobko/AeroSpace)
- [AeroSpace guide](https://nikitabobko.github.io/AeroSpace/guide)
- [AeroSpace commands](https://nikitabobko.github.io/AeroSpace/commands)
- [AeroSpace contributing guide](./CONTRIBUTING.md)

## Build And Test

```bash
swift test
xcodebuild -scheme AeroSpace -configuration Release -destination 'generic/platform=macOS' build
```

On this machine, direct `swift test` is the reliable test entry point. Some upstream wrapper scripts require Bash 5.

## License

This fork preserves the upstream license and third-party notices. See [LICENSE.txt](./LICENSE.txt) and [legal/](./legal/).
