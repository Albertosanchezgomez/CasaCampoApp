//
//  TabCoordinator.swift
//  CasaCampo
//
//  Created by Alberto Sanchez Gomez on 8/11/25.
//

import SwiftUI
import Core
import Auth
import Combine
import Home

final class TabCoordinator: ObservableObject {
    enum Route: Hashable {
        case auth
    }

    @Published var selectedTab: Tab = .home
    @Published var path = NavigationPath()

    enum Tab: Hashable {
        case home
        case profile
        case search
        case settings
    }
}

struct TabContainerView: View {
    @ObservedObject var coordinator: TabCoordinator
    @EnvironmentObject private var firebase: FirebaseManager

    private let authFactory = AuthModule.uiFactory()
    private let homeFactory = HomeModule.uiFactory()

    var body: some View {
        Group {
            if firebase.isLoggedIn {
                mainTabs
            } else {
                authFactory.makeAuthView()
            }
        }
    }

    // MARK: - MAIN TABS
    private var mainTabs: some View {
        TabView(selection: $coordinator.selectedTab) {
            homeFactory.makeHomeView()
                .tabItem { Label("Home", systemImage: "house") }
                .tag(TabCoordinator.Tab.home)

            // MARK: PROFILE TAB
            Text("Perfil")
                .tabItem { Label("Perfil", systemImage: "person") }
                .tag(TabCoordinator.Tab.profile)

            // MARK: SEARCH TAB
            Text("Buscar")
                .tabItem { Label("Buscar", systemImage: "magnifyingglass") }
                .tag(TabCoordinator.Tab.search)

            // MARK: SETTINGS TAB
            Text("Ajustes")
                .tabItem { Label("Ajustes", systemImage: "gearshape") }
                .tag(TabCoordinator.Tab.settings)
        }
    }
}
