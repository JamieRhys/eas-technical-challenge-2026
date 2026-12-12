//
//  GetGeoCoordsUseCase.swift
//  WeatherAppDemo
//
//  Created by Jamie-Rhys Edwards on 12/12/2026.
//

import Foundation

protocol GetLocationCoordsUseCaseProtocol {
    func execute(location: Location) async throws -> (latitude: Float, longitude: Float)
}

/// Delegate `struct` to request the `latitude` and `longitude` of a given location.
struct GetLocationCoordsUseCase: GetLocationCoordsUseCaseProtocol {
// MARK: - Initialisation
    
    init() {}
    
// MARK: - Execute
    
    /// Initiates the execution of the use case.
    ///
    /// - Parameters:
    ///     - location: The location to get the `latitude` and `longitude` for.
    /// - Returns: The `latitude` and `longitude` `Float`'s in a `Tuple` format. If nothing returned, then `nil`.
    ///
    func execute(location: Location) async throws -> (latitude: Float, longitude: Float) {
        return (latitude: location.latitude, longitude: location.longitude)
    }
    
}
