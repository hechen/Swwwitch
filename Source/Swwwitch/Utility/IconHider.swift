import Foundation

enum IconHider {
    static func hidden() -> Bool {
        UserDefaults(suiteName: "com.apple.finder")?
            .object(forKey: "CreateDesktop") as? Bool == false
    }

    @discardableResult
    static func switchHidden(_ hide: Bool) -> Bool {
        guard hidden() != hide else { return true }
        let val = hide ? "false" : "true"
        let proc = Process()
        proc.executableURL = URL(fileURLWithPath: "/bin/bash")
        proc.arguments = ["-c", "defaults write com.apple.finder CreateDesktop \(val); killall Finder"]
        do {
            try proc.run()
            proc.waitUntilExit()
            return proc.terminationStatus == 0
        } catch {
            return false
        }
    }
}
