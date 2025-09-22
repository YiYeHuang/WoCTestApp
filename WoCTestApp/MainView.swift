//
//  MainView.swift
//  WoCTestApp
//
//  Created by YIYE HUANG on 2025-09-20.
//

import SwiftUI

enum SidebarItem: String, CaseIterable, Identifiable {
    case home = "Home"
    case dashboard = "Dashboard"
    case settings = "Settings"
    case about = "About"
    
    var id: String { self.rawValue }
    
    var icon: String {
        switch self {
        case .home: return "house"
        case .dashboard: return "chart.bar"
        case .settings: return "gear"
        case .about: return "info.circle"
        }
    }
}

struct MainView: View {
    @State private var selectedItem: SidebarItem = .home
    
    var body: some View {
        NavigationSplitView {
            // Sidebar
            List(SidebarItem.allCases, selection: $selectedItem) { item in
                NavigationLink(value: item) {
                    HStack {
                        Image(systemName: item.icon)
                            .foregroundColor(.accentColor)
                            .frame(width: 20)
                        Text(item.rawValue)
                    }
                }
            }
            .navigationTitle("Menu")
        } detail: {
            // Main content area
            Group {
                switch selectedItem {
                case .home:
                    HomeView()
                case .dashboard:
                    DashboardView()
                case .settings:
                    SettingsView()
                case .about:
                    AboutView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

#Preview {
    MainView()
}