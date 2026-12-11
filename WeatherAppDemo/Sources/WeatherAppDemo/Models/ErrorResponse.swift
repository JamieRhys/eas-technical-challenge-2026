//
//  ErrorResponse.swift
//  WeatherAppDemo
//
//  Created by Jamie-Rhys Edwards on 10/12/2026.
//

import Foundation

/// When the API returns an error, this will be provided to the code.
public struct ErrorResponse: Decodable, Hashable {
    var error: Bool
    var reason: String
}
