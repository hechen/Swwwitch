# Swwwitch

![Swift 6](https://img.shields.io/badge/Swift-6-F05138.svg?style=flat) ![macOS 14+](https://img.shields.io/badge/macOS-14%2B-blue.svg?style=flat)

A simple macOS menu bar utility with three toggles:

- **Dark Mode** — switch system appearance via AppleScript
- **Hide Desktop Icons** — toggle Finder's `CreateDesktop` preference
- **Caffeinate** — keep your Mac awake

Plus a **Launch at Login** toggle powered by `SMAppService`.

![Interface](.assets/main.png)

## Requirements

- macOS 14 (Sonoma) or later
- Xcode 16+ / Swift 6

## Building

The project uses [XcodeGen](https://github.com/yonaskolb/XcodeGen) to generate the Xcode project:

```bash
brew install xcodegen   # if needed
xcodegen generate
open Swwwitch.xcodeproj
```

Or build from the command line:

```bash
xcodegen generate
xcodebuild -scheme Swwwitch -configuration Release build
```

## How It Works

| Feature | Implementation |
|---------|---------------|
| Dark Mode | AppleScript → System Events |
| Hide Desktop Icons | `defaults write com.apple.finder CreateDesktop` + `killall Finder` |
| Caffeinate | `/usr/bin/caffeinate` process |
| Launch at Login | `SMAppService.mainApp` (no helper app needed) |

The app runs as a menu bar agent (`LSUIElement`) using SwiftUI's `MenuBarExtra`.

## License

MIT
