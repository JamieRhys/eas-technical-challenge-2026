//
//  GetWeatherUseCase.swift
//  WeatherAppDemo
//
//  Created by Jamie-Rhys Edwards on 12/12/2026.
//

import Foundation
import OSLog

protocol GetWeatherUseCaseProtocol {
    func execute(latitude: Float, longitude: Float) async -> (data: Weather?, error: ErrorResponse?)
}

/// Delegate `struct` to request `Weather` data.
struct GetWeatherUseCase: GetWeatherUseCaseProtocol {
// MARK: - Properties
    
    private let openMeteo: OpenMeteo
    
// MARK: - Initialisation
    
    init(openMeteo: OpenMeteo) {
        self.openMeteo = openMeteo
    }
    
// MARK: - Execute
    
    /// Executes the use case to acquire the `Weather` data.
    ///
    /// - Parameters:
    ///     - latitude: The latitude of the location
    ///     - longitude: The longitude of the location
    ///
    /// - Returns: If successful, `data` will not be `nil`, however, if there is an issue, `error` will not be `nil`.
    func execute(latitude: Float, longitude: Float) async -> (data: Weather?, error: ErrorResponse?) {
        return await openMeteo.fetchWeatherData(lat: latitude, long: longitude)
    }
    
}
