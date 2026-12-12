//
//  MainScreen.swift
//  WeatherAppDemo
//
//  Created by Jamie-Rhys Edwards on 11/12/2026.
//

import SwiftCrossUI

/// An intermediary `struct` to allow the `MainView` to be previewable without the need of having complex dependencies.
struct MainScreen: View {
// MARK: - Properties
    
    @State private var viewModel: MainView.ViewModel
    @Published private var navigationPath: NavigationPath
    
// MARK: - Initialisation
    
    init(
        getLocationsUseCase: GetLocationsUseCaseProtocol,
        getLocationCoordsUseCase: GetLocationCoordsUseCaseProtocol,
        getWeatherUseCase: GetWeatherUseCaseProtocol,
    ) {
        self.navigationPath = NavigationPath()
        self.viewModel = MainView.ViewModel(
            getLocationsUseCase: getLocationsUseCase,
            getLocationCoordsUseCase: getLocationCoordsUseCase,
            getWeatherUseCase: getWeatherUseCase,
        )
    }
    
// MARK: - Body
    
    var body: some View {
        MainView(
            state: $viewModel.state,
            navigationPath: $navigationPath,
            onAction: { viewModel.handle($0) },
        )
    }
}
