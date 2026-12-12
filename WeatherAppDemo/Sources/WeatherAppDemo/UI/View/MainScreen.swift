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
    
    @State var viewModel: MainView.ViewModel
    
// MARK: - Initialisation
    
    init(
        getLocationsUseCase: GetLocationsUseCaseProtocol,
        getLocationCoordsUseCase: GetLocationCoordsUseCaseProtocol,
    ) {
        self.viewModel = MainView.ViewModel(
            getLocationsUseCase: getLocationsUseCase,
            getLocationCoordsUseCase: getLocationCoordsUseCase,
        )
    }
    
// MARK: - Body
    
    var body: some View {
        MainView(
            state: $viewModel.state,
        )
    }
}
