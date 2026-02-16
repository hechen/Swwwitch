import AppKit

enum Appearance {
    static var isDarkTheme: Bool {
        NSAppearance.currentDrawing().bestMatch(from: [.darkAqua, .aqua]) == .darkAqua
    }

    @discardableResult
    static func switchTheme(dark: Bool) -> Bool {
        let script = """
            tell application "System Events"
                tell appearance preferences
                    set dark mode to \(dark ? "true" : "false")
                end tell
            end tell
            """
        var error: NSDictionary?
        guard let obj = NSAppleScript(source: script) else { return false }
        obj.executeAndReturnError(&error)
        return error == nil
    }
}
