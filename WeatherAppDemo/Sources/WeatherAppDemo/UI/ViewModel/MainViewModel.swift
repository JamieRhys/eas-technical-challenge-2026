//
//  MainViewModel.swift
//  WeatherAppDemo
//
//  Created by Jamie-Rhys Edwards on 11/12/2026.
//

import SwiftCrossUI

extension MainView {
    enum Actions: Equatable {
        case onSearchSubmit
    }
    
    struct ViewState {
        var searchText = ""
        var locationName = ""
        var coords = ""
        var elevation = ""
        var timezone = ""
        var country = ""
        var currentTemperature = ""
        var weatherString = ""
        var windSpeed = ""
        var windDirection = ""
        var errorMessageText: String? = nil
    }
    
    class ViewModel: ObservableObject {
        // MARK: - Properties
        
        @Published var state = ViewState()
        
        private let getLocationsUseCase: GetLocationsUseCaseProtocol
        private let getLocationCoordsUseCase: GetLocationCoordsUseCaseProtocol
        private let getWeatherUseCase: GetWeatherUseCaseProtocol
        
        // MARK: - Initialisation
        
        init(
            getLocationsUseCase: GetLocationsUseCaseProtocol,
            getLocationCoordsUseCase: GetLocationCoordsUseCaseProtocol,
            getWeatherUseCase: GetWeatherUseCaseProtocol,
        ) {
            self.getLocationsUseCase = getLocationsUseCase
            self.getLocationCoordsUseCase = getLocationCoordsUseCase
            self.getWeatherUseCase = getWeatherUseCase
            
            loadWeatherData()
        }
        
        // MARK: - Functions
        
        func handle(_ action: Actions) {
            switch (action) {
                case .onSearchSubmit: onSearchSubmit()
            }
        }
        
        // Loads weather data for a given location name. This automatically defaults to Cardiff when the search function
        // has not been used.
        private func loadWeatherData(name: String = "Cardiff") {
            _ = Task {
                let errorMessage = "Could not acquire weather data for \(name)"
                guard let location = try await getLocationsUseCase.execute(name: name).first else {
                    print(errorMessage)
                    state.errorMessageText = "Could not acquire weather data for \(name)"
                    return
                    
                }
                let coords = try await getLocationCoordsUseCase.execute(location: location)
                
                let weatherResponses = await getWeatherUseCase.execute(latitude: coords.latitude, longitude: coords.longitude)
                
                state.locationName = location.name
                state.coords = coordinates(latitude: location.latitude, longitude: location.longitude)
                state.elevation = elevation(location.elevation)
                state.timezone = timezone(location.timezone)
                state.country = country(location.country)
                
                if let error = weatherResponses.error {
                    print("\(errorMessage) Reason: \(error.reason)")
                    state.errorMessageText = "Could not acquire weather data for \(name)"
                } else if let weather = weatherResponses.data {
                    state.currentTemperature = currentTemp(weather.current.temperature2m)
                    state.weatherString = weatherString(weather.current.weatherCode)
                    state.windSpeed = windSpeed(weather.current.windSpeed10m)
                }
            }
        }
        
        private func coordinates(latitude: Float, longitude: Float) -> String { String("Coordinates: \(abs(latitude))°\(latitude < 0 ? "S" : "N") \(abs(longitude))°\(longitude < 0 ? "W" : "E")") }
        private func elevation(_ elevation: Float) -> String { String("Elevation \(elevation)m (Above Sea Level)") }
        private func timezone(_ timezone: String) -> String { String("Timezone: \(timezone)") }
        private func country(_ country: String?) -> String { String("Country: \(country ?? "Not Provided")") }
        private func currentTemp(_ temp: Float) -> String { String("\(Int(temp.rounded()))°c") }
        private func weatherString(_ weatherCode: Float) -> String { String(weatherCode.weatherString()) }
        private func windSpeed(_ windSpeed: Float) -> String { String("Wind: \(Int(windSpeed.rounded())) km/h") }
        
        // MARK: - On Tap Handlers
        
        /// When called, this triggers another weather data load using the provided `searchText` in `state`.
        private func onSearchSubmit() {
            if state.errorMessageText != nil { state.errorMessageText = nil }
            loadWeatherData(name: state.searchText)
        }
        
    }
}
