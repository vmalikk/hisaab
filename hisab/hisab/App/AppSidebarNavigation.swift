import SwiftUI

enum NavigationItem: Hashable {
    case dashboard
    case groups
    case activity
    case settings
}

struct AppSidebarNavigation: View {
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    @State private var selection: NavigationItem = .dashboard
    
    var body: some View {
        ZStack {
            // Background
            AuroraMesh()
            
            if horizontalSizeClass == .compact {
                // iPhone Layout
                ZStack(alignment: .bottom) {
                    TabView(selection: $selection) {
                        DashboardView()
                            .tag(NavigationItem.dashboard)
                        
                        Text("Groups")
                            .foregroundStyle(.white)
                            .tag(NavigationItem.groups)
                        
                        Text("Activity")
                            .foregroundStyle(.white)
                            .tag(NavigationItem.activity)
                        
                        Text("Settings")
                            .foregroundStyle(.white)
                            .tag(NavigationItem.settings)
                    }
                    .tabViewStyle(.page(indexDisplayMode: .never))
                    
                    // Custom Capsule Bar
                    HStack {
                        ForEach([NavigationItem.dashboard, .groups, .activity, .settings], id: \.self) { item in
                            Spacer()
                            Button {
                                selection = item
                            } label: {
                                Image(systemName: icon(for: item))
                                    .font(.system(size: 20))
                                    .foregroundStyle(selection == item ? Color.plasmaCyan : Color.white.opacity(0.5))
                            }
                            Spacer()
                        }
                    }
                    .padding(.vertical, 20)
                    .background(.ultraThinMaterial)
                    .clipShape(Capsule())
                    .padding(.horizontal, 40)
                    .padding(.bottom, 10)
                }
            } else {
                // iPad / macOS Layout
                NavigationSplitView {
                    List(selection: $selection) {
                        NavigationLink(value: NavigationItem.dashboard) {
                            Label("Dashboard", systemImage: "chart.bar")
                        }
                        NavigationLink(value: NavigationItem.groups) {
                            Label("Groups", systemImage: "person.3")
                        }
                        NavigationLink(value: NavigationItem.activity) {
                            Label("Activity", systemImage: "list.bullet")
                        }
                        NavigationLink(value: NavigationItem.settings) {
                            Label("Settings", systemImage: "gear")
                        }
                    }
                    .navigationTitle("Hissab")
                    #if os(macOS)
                    .listStyle(.sidebar)
                    #else
                    .listStyle(.insetGrouped)
                    #endif
                    .background(.ultraThinMaterial)
                    .scrollContentBackground(.hidden)
                    
                } detail: {
                    ZStack {
                        switch selection {
                        case .dashboard:
                            DashboardView()
                        case .groups:
                            Text("Groups")
                                .foregroundStyle(.white)
                        case .activity:
                            Text("Activity")
                                .foregroundStyle(.white)
                        case .settings:
                            Text("Settings")
                                .foregroundStyle(.white)
                        }
                    }
                    .frame(maxWidth: 800)
                }
            }
        }
    }
    
    func icon(for item: NavigationItem) -> String {
        switch item {
        case .dashboard: return "chart.bar"
        case .groups: return "person.3"
        case .activity: return "list.bullet"
        case .settings: return "gear"
        }
    }
}
