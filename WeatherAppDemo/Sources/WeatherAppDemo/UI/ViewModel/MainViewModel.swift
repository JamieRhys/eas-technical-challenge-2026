//
//  MainViewModel.swift
//  WeatherAppDemo
//
//  Created by Jamie-Rhys Edwards on 11/12/2026.
//

import SwiftCrossUI


extension MainView {
    enum Actions: Equatable {
        
    }
    
    struct ViewState {
        var searchText = "This is searchable text - eventually"
        var locationName = ""
    }
    
    class ViewModel: ObservableObject {
    // MARK: - Properties
        
        @Published var state = ViewState()
        
        private let getLocationsUseCase: GetLocationsUseCaseProtocol
        private let getLocationCoordsUseCase: GetLocationCoordsUseCaseProtocol
        
    // MARK: - Initialisation
        
        init(
            getLocationsUseCase: GetLocationsUseCaseProtocol,
            getLocationCoordsUseCase: GetLocationCoordsUseCaseProtocol
        ) {
            self.getLocationsUseCase = getLocationsUseCase
            self.getLocationCoordsUseCase = getLocationCoordsUseCase
            
            loadWeatherData()
        }
        
    // MARK: - Functions
        
        // Loads weather data for a given location name. This automatically defaults to Cardiff when the search function
        // has not been used.
        private func loadWeatherData(name: String = "Cardiff") {
            _ = Task {
                guard let location = try await getLocationsUseCase.execute(name: name).first else {
                    print("Could not acquire weather data for \(name)")
                    return
                    
                }
                let coords = try await getLocationCoordsUseCase.execute(location: location)
                
                state.locationName = location.name
                
                print("Name: \(location.name), coords: \(coords.latitude), \(coords.longitude)")
            }
        }
        
    // MARK: - On Tap Handlers
    }
}
