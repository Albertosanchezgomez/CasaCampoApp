//
//  AppCoordinator.swift
//  CasaCampo
//
//  Created by Alberto Sanchez Gomez on 8/11/25.
//

import SwiftUI
import Combine

final class AppCoordinator: ObservableObject {
    let coordinator = TabCoordinator()

    @ViewBuilder
    func build() -> some View {
        TabContainerView(coordinator: coordinator)
    }
}
