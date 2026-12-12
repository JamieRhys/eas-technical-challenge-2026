//
//  File.swift
//  WeatherAppDemo
//
//  Created by Jamie-Rhys Edwards on 12/12/2026.
//

import Foundation
import OSLog

protocol GetLocationsUseCaseProtocol {
    func execute(name: String) async throws -> [Location]
}

/// Delegate `struct` to request a collection of `Location` domain models.
struct GetLocationsUseCase: GetLocationsUseCaseProtocol {
// MARK: - Properties
    
    private let openMeteo: OpenMeteo
    
// MARK: - Initialisation
    
    init(openMeteo: OpenMeteo) {
        self.openMeteo = openMeteo
    }
    
// MARK: - Execute
    
    /// Executes the use case to acquire a collection of `Location`'s
    ///
    /// - Parameters:
    ///     - name: The name of the location wanted.
    ///
    /// - Returns: A collection of `Location` domain models.
    func execute(name: String) async throws -> [Location] {
        let responses = await openMeteo.fetchGeocodeData(name: name)
        
        if let error = responses.error {
            Logger.statistics.error("Error found: \(error.reason)")
            return []
        } else if let data = responses.data {
            return data.map {
                Location(
                    name: $0.name,
                    latitude: $0.latitude,
                    longitude: $0.longitude,
                    elevation: $0.elevation,
                    timezone: $0.timezone,
                    featureCode: $0.featureCode,
                    countryCode: $0.countryCode,
                    country: $0.country,
                )
            }
        }
        
        return []
    }
    
}
