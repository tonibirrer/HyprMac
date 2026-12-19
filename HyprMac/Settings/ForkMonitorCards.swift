// Fork-only cards on Settings → Monitors: link monitors, the single-screen
// accordion and the game screen. Kept in their own file so upstream's
// MonitorsSettingsView only gains the three lines that place them.

import SwiftUI
import UniformTypeIdentifiers

/// All monitors show one workspace (TilingEngine.linkedMonitors).
struct LinkMonitorsCard: View {
    @ObservedObject var config = UserConfig.shared

    var body: some View {
        SettingsCard("Linked monitors",
                     footer: "While linked, every display shows the same workspace, so the per-display workspace choices are hidden.") {
            SettingsRow("Link monitors", icon: "link",
                        subtitle: "All monitors show one workspace; tiles balance across screens by size, never spanning a border.",
                        divider: false) {
                Toggle("", isOn: $config.linkedMonitors)
                    .toggleStyle(HyprToggleStyle())
            }
        }
    }
}

/// AeroSpace-style accordion while only the chosen screen is connected.
struct AccordionCard: View {
    @ObservedObject var config = UserConfig.shared
    let screens: [NSScreen]

    var body: some View {
        SettingsCard("Accordion (single screen)",
                     footer: "When the chosen monitor is the only screen connected, windows stack near-fullscreen with the neighbors peeking out on each side. Focus and swap keybinds step through the stack. Behind the scenes windows still slot into the tiling layout, so reconnecting a monitor restores the exact tiled arrangement.") {
            SettingsRow("Accordion on single screen", icon: "rectangle.stack",
                        subtitle: "Replace tiling with a stacked accordion while only one screen is connected.",
                        divider: config.accordionMode) {
                Toggle("", isOn: $config.accordionMode)
                    .toggleStyle(HyprToggleStyle())
            }
            if config.accordionMode {
                SettingsRow("Monitor", icon: "display",
                            subtitle: "Accordion only activates when this screen is the one left.") {
                    SettingsMenuPicker(options: [(value: String?.none, label: builtInLabel)]
                                        + accordionMonitorChoices.map { (value: String?.some($0), label: $0) },
                                       selection: $config.accordionMonitor)
                }
                SettingsRow("Side overlap", icon: "arrow.left.and.right",
                            subtitle: "Visible sliver of the neighboring windows on each side. 0 stacks the windows edge to edge.",
                            divider: false) {
                    SettingsSlider(value: Binding(get: { Double(config.accordionOverlap) },
                                                  set: { config.accordionOverlap = CGFloat($0) }),
                                   range: 0...200, step: 5, label: { "\(Int($0)) px" })
                }
            }
        }
    }

    /// The "built-in display" default, naming the panel when it is connected.
    private var builtInLabel: String {
        if let builtIn = screens.first(where: { $0.isBuiltIn }) {
            return "Built-in display (\(builtIn.localizedName))"
        }
        return "Built-in display"
    }

    /// Current screens plus a saved choice that isn't connected right now,
    /// so the stored choice never silently renders as something else.
    private var accordionMonitorChoices: [String] {
        var names = screens.map(\.localizedName)
        if let saved = config.accordionMonitor, !names.contains(saved) { names.append(saved) }
        return names
    }
}

/// The screen a running game takes over.
struct GameScreenCard: View {
    @ObservedObject var config = UserConfig.shared
    let screens: [NSScreen]

    var body: some View {
        SettingsCard("Game screen",
                     footer: "While a game runs, its screen is off limits for tiles: they move to the other screens, new windows open there, and HyprMac moves the game onto the game screen, leaving and re-entering fullscreen if needed. Games are detected from their App Store category or Game Mode support; add any others here.") {
            SettingsRow("Game screen", icon: "gamecontroller",
                        subtitle: "The monitor a running game takes over.") {
                SettingsMenuPicker(options: [(value: String?.none, label: "Off")]
                                    + gameMonitorChoices.map { (value: String?.some($0), label: $0) },
                                   selection: $config.gameMonitor)
            }
            ForEach(config.gameBundleIDs.sorted(), id: \.self) { bundleID in
                SettingsRow(appName(for: bundleID), icon: "app", subtitle: bundleID) {
                    Button {
                        config.gameBundleIDs.remove(bundleID)
                    } label: {
                        Image(systemName: "minus.circle.fill")
                            .foregroundStyle(.red.opacity(0.75))
                    }
                    .buttonStyle(.borderless)
                }
            }
            SettingsRow("Add game", icon: "plus",
                        subtitle: "For a game that is not detected on its own.",
                        divider: false) {
                Button("Choose…") { pickGame() }
                    .buttonStyle(.settings)
            }
        }
    }

    /// Current screens plus a saved game monitor that isn't connected.
    private var gameMonitorChoices: [String] {
        var names = screens.map(\.localizedName)
        if let saved = config.gameMonitor, !names.contains(saved) { names.append(saved) }
        return names
    }

    private func appName(for bundleID: String) -> String {
        guard let url = NSWorkspace.shared.urlForApplication(withBundleIdentifier: bundleID) else { return bundleID }
        return FileManager.default.displayName(atPath: url.path)
    }

    private func pickGame() {
        let panel = NSOpenPanel()
        panel.title = "Select Game"
        panel.allowedContentTypes = [.application]
        panel.allowsMultipleSelection = false
        panel.directoryURL = URL(fileURLWithPath: "/Applications")
        panel.canChooseDirectories = false
        if panel.runModal() == .OK, let url = panel.url,
           let id = Bundle(url: url)?.bundleIdentifier {
            config.gameBundleIDs.insert(id)
        }
    }
}
