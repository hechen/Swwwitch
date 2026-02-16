import SwiftUI
import ServiceManagement

@main
struct SwwwitchApp: App {
    @State private var isDarkMode = Appearance.isDarkTheme
    @State private var desktopHidden = IconHider.hidden()
    @State private var caffeinateActive = Caffeinate.isActive
    @State private var launchAtLogin = SMAppService.mainApp.status == .enabled

    var body: some Scene {
        MenuBarExtra("Swwwitch", image: "Switch") {
            VStack(alignment: .leading, spacing: 12) {
                Toggle("Dark Mode", isOn: $isDarkMode)
                    .onChange(of: isDarkMode) { _, newValue in
                        Task.detached { Appearance.switchTheme(dark: newValue) }
                    }

                Toggle("Hide Desktop Icons", isOn: $desktopHidden)
                    .onChange(of: desktopHidden) { _, newValue in
                        Task.detached { IconHider.switchHidden(newValue) }
                    }

                Toggle("Caffeinate", isOn: $caffeinateActive)
                    .onChange(of: caffeinateActive) { _, newValue in
                        Task.detached { Caffeinate.switchCaffeinate(enable: newValue) }
                    }

                Divider()

                Toggle("Launch at Login", isOn: $launchAtLogin)
                    .onChange(of: launchAtLogin) { _, newValue in
                        do {
                            if newValue {
                                try SMAppService.mainApp.register()
                            } else {
                                try SMAppService.mainApp.unregister()
                            }
                        } catch {
                            launchAtLogin = !newValue
                        }
                    }

                Divider()

                Button("Quit") {
                    NSApplication.shared.terminate(nil)
                }
                .keyboardShortcut("q")
            }
            .padding(8)
        }
        .menuBarExtraStyle(.window)
    }
}
