import SwiftUI

private struct ScreenOption: Identifiable {
    let displayID: UInt32
    let name: String
    var id: UInt32 { displayID }
}

struct GeneralSettingsView: View {
    @EnvironmentObject private var store: ConfigStore

    private var availableScreens: [ScreenOption] {
        NSScreen.screens.compactMap { screen in
            guard let id = screen.displayID else { return nil }
            let name = screen.localizedName ?? "Display \(id)"
            return ScreenOption(displayID: id, name: name)
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                card {
                    VStack(alignment: .leading, spacing: 10) {
                        Text(loc("Language"))
                            .font(.headline)

                        Picker("", selection: $store.config.preferences.language) {
                            ForEach(AppLanguage.allCases, id: \.self) { lang in
                                Text(lang.displayName).tag(lang)
                            }
                        }
                        .pickerStyle(.radioGroup)
                        .labelsHidden()
                        .onChange(of: store.config.preferences.language) { _, newLang in
                            Localization.setLanguage(newLang)
                        }
                    }
                }

                card {
                    VStack(alignment: .leading, spacing: 10) {
                        Text(loc("Default click action"))
                            .font(.headline)

                        Picker("", selection: $store.config.preferences.defaultLaunchMode) {
                            ForEach(LaunchMode.allCases, id: \.self) { mode in
                                Text(mode.label).tag(mode)
                            }
                        }
                        .pickerStyle(.radioGroup)
                        .labelsHidden()

                        Text(loc("The other action runs on right-click or two-finger tap, so both are always reachable."))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }

                card {
                    VStack(alignment: .leading, spacing: 10) {
                        Toggle(isOn: $store.config.preferences.instantSpaceSwitching) {
                            Text(loc("Instant Space switching"))
                                .font(.headline)
                        }
                        .toggleStyle(.switch)

                        Text(loc("When focusing a session on a different Space, switch instantly instead of the default macOS slide animation. Requires Input Monitoring permission."))
                            .font(.caption)
                            .foregroundStyle(.secondary)

                        Button {
                            NSWorkspace.shared.open(
                                URL(string: "x-apple.systempreferences:com.apple.preference.security?Privacy_ListenEvent")!
                            )
                        } label: {
                            Label(loc("Open Input Monitoring Settings"), systemImage: "lock.shield")
                        }
                        .controlSize(.small)
                    }
                }

                card {
                    VStack(alignment: .leading, spacing: 10) {
                        Text(loc("Display"))
                            .font(.headline)

                        Picker("", selection: $store.config.preferences.screenMode) {
                            ForEach(ScreenMode.allCases, id: \.self) { mode in
                                Text(mode.label).tag(mode)
                            }
                        }
                        .pickerStyle(.radioGroup)
                        .labelsHidden()

                        if store.config.preferences.screenMode == .fixed {
                            Picker(loc("Screen"), selection: $store.config.preferences.fixedScreenID) {
                                Text(loc("Main display")).tag(UInt32?(nil))
                                ForEach(availableScreens, id: \.id) { screen in
                                    Text(screen.name).tag(UInt32?(screen.displayID))
                                }
                            }
                            .pickerStyle(.radioGroup)
                        }

                        Text(loc("Choose which screen the Rig panel anchors to."))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }

                card {
                    VStack(alignment: .leading, spacing: 10) {
                        Text(loc("Worktrees"))
                            .font(.headline)

                        Toggle(isOn: $store.config.preferences.alwaysUseWorktrees) {
                            Text(loc("Always use worktrees"))
                        }
                        .toggleStyle(.switch)

                        Text(loc("When enabled, the worktree badge is on by default in the prompt box."))
                            .font(.caption)
                            .foregroundStyle(.secondary)

                        Picker(loc("Worktree location"), selection: $store.config.preferences.worktreeLocation) {
                            ForEach(WorktreeLocation.allCases, id: \.self) { loc in
                                Text(loc.label).tag(loc)
                            }
                        }
                        .pickerStyle(.radioGroup)

                        Text(loc("Where new worktrees are created. Temp is cleaned on reboot; parent directory keeps them alongside the project."))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .padding(20)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .background(Color(nsColor: .windowBackgroundColor))
    }

    @ViewBuilder
    private func card<Content: View>(@ViewBuilder _ content: () -> Content) -> some View {
        content()
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .fill(Color(nsColor: .controlBackgroundColor))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 10, style: .continuous)
                    .stroke(Color.primary.opacity(0.06), lineWidth: 0.5)
            )
    }
}
