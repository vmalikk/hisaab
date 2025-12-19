//
//  AppSidebarNavigation.swift
//  hisab
//
//  Created by vikram on 12/19/25.
//

import SwiftUI

/// Navigation items for the app
enum NavigationItem: String, CaseIterable, Identifiable {
    case dashboard = "Dashboard"
    case groups = "Groups"
    case activity = "Activity"
    case settings = "Settings"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .dashboard: return "chart.bar.fill"
        case .groups: return "person.3.fill"
        case .activity: return "clock.fill"
        case .settings: return "gearshape.fill"
        }
    }
}

/// Adaptive navigation that switches between TabView (iPhone) and NavigationSplitView (iPad/Mac)
struct AppSidebarNavigation: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @State private var selectedItem: NavigationItem = .dashboard
    
    var body: some View {
        if horizontalSizeClass == .compact {
            // iPhone: Custom floating tab bar
            compactNavigation
        } else {
            // iPad/Mac: Sidebar with split view
            regularNavigation
        }
    }
    
    // MARK: - Compact (iPhone)
    
    private var compactNavigation: some View {
        ZStack {
            AuroraMesh()
            
            TabView(selection: $selectedItem) {
                ForEach(NavigationItem.allCases) { item in
                    destinationView(for: item)
                        .tag(item)
                        .tabItem {
                            Label(item.rawValue, systemImage: item.icon)
                        }
                }
            }
            .tint(.plasmaCyan)
        }
    }
    
    // MARK: - Regular (iPad/Mac)
    
    private var regularNavigation: some View {
        NavigationSplitView {
            ZStack {
                AuroraMesh()
                
                List(NavigationItem.allCases, selection: $selectedItem) { item in
                    NavigationLink(value: item) {
                        Label(item.rawValue, systemImage: item.icon)
                            .foregroundColor(.starlightWhite)
                            .font(.hissabBody)
                    }
                    .listRowBackground(Color.clear)
                }
                .scrollContentBackground(.hidden)
                .navigationTitle("Hissab")
            }
        } detail: {
            ZStack {
                AuroraMesh()
                
                // Constrain detail view width to prevent stretched UI
                destinationView(for: selectedItem)
                    .frame(maxWidth: 800)
            }
        }
    }
    
    // MARK: - Destination Views
    
    @ViewBuilder
    private func destinationView(for item: NavigationItem) -> some View {
        switch item {
        case .dashboard:
            DashboardView()
        case .groups:
            PlaceholderView(title: "Groups", icon: "person.3.fill")
        case .activity:
            PlaceholderView(title: "Activity", icon: "clock.fill")
        case .settings:
            PlaceholderView(title: "Settings", icon: "gearshape.fill")
        }
    }
}

/// Placeholder view for unimplemented features
struct PlaceholderView: View {
    let title: String
    let icon: String
    
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: icon)
                .font(.system(size: 60))
                .foregroundColor(.plasmaCyan)
            
            Text(title)
                .headerText()
                .foregroundColor(.starlightWhite)
            
            Text("Coming Soon")
                .captionText()
                .foregroundColor(.starlightWhite.opacity(0.6))
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview("iPhone") {
    AppSidebarNavigation()
        .environment(\.horizontalSizeClass, .compact)
}

#Preview("iPad") {
    AppSidebarNavigation()
        .environment(\.horizontalSizeClass, .regular)
}
