//
//  MainView.swift
//  CCApp
//
//  Created by Alberto Sanchez Gomez on 29/11/25.
//

import Core
import SwiftUI

@main
struct MainView: App {
    @StateObject private var coordinator: AppCoordinator
    @StateObject var firebase = FirebaseManager.shared

    init() {
        FirebaseManager.shared.configure()
        _coordinator = StateObject(wrappedValue: AppCoordinator())
    }

    var body: some Scene {
        WindowGroup {
            coordinator.build()
                .environmentObject(firebase)
        }
    }
}
