import Foundation

enum Caffeinate {
    static var isActive: Bool {
        let proc = Process()
        proc.executableURL = URL(fileURLWithPath: "/usr/bin/pgrep")
        proc.arguments = ["-x", "caffeinate"]
        let pipe = Pipe()
        proc.standardOutput = pipe
        proc.standardError = FileHandle.nullDevice
        do {
            try proc.run()
            proc.waitUntilExit()
            return proc.terminationStatus == 0
        } catch {
            return false
        }
    }

    static func switchCaffeinate(enable: Bool) {
        let proc = Process()
        proc.executableURL = URL(fileURLWithPath: "/bin/bash")
        if enable {
            proc.arguments = ["-c", "caffeinate &"]
        } else {
            proc.arguments = ["-c", "killall caffeinate"]
        }
        do {
            try proc.run()
            proc.waitUntilExit()
        } catch {}
    }
}
