import SwiftUI

struct SettingsView: View {
    @State private var selection: SettingsTab = .general

    var body: some View {
        NavigationSplitView {
            List(selection: $selection) {
                Label(loc("General"), systemImage: "gearshape.fill")
                    .tag(SettingsTab.general)
                Label(loc("Agents"), systemImage: "sparkles.rectangle.stack")
                    .tag(SettingsTab.agents)
                Label(loc("Prompts"), systemImage: "quote.bubble")
                    .tag(SettingsTab.prompts)
                Label(loc("Projects"), systemImage: "folder")
                    .tag(SettingsTab.projects)
            }
            .navigationSplitViewColumnWidth(min: 180, ideal: 200, max: 240)
        } detail: {
            switch selection {
            case .general:
                GeneralSettingsView()
                    .navigationTitle(loc("General"))
            case .agents:
                AgentsSettingsView()
                    .navigationTitle(loc("Agents"))
            case .prompts:
                PromptsSettingsView()
                    .navigationTitle(loc("Prompts"))
            case .projects:
                ProjectsSettingsView()
                    .navigationTitle(loc("Projects"))
            }
        }
        .frame(minWidth: 640, minHeight: 460)
    }
}

private enum SettingsTab: Hashable {
    case general
    case agents
    case prompts
    case projects
}
