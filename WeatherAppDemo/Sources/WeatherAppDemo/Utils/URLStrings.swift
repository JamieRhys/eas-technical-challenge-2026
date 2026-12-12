//
//  URLStrings.swift
//  WeatherAppDemo
//
//  Created by Jamie-Rhys Edwards on 11/12/2026.
//

/// `Strings` used by the `OpenMeteo` stack to contact the `Open-Meteo` API and retrieve weather and geocode data as necessary.
struct URLStrings {
    static let urlScheme = "https"
    static let urlDomain = "api.open-meteo.com"
    static let versionPath = "/v1/"
    static let formatRequest = "format" // This is required to be postfixed to the URL.
    static let urlPostfix = "flatbuffers" // This is required to be postfixed to the URL.
    
    // Geo-Coding
    static let geoCodingPrefix = "geocoding-"
    static let geoCodingPath = "/search"
    static let nameRequest = "name"
    static let countRequest = "count"
    static let languageRequest = "language"
    static let timeFormatRequest = "timeformat"
    
    // Weather
    static let weatherPath = "forecast"
    static let latRequest = "latitude"
    static let longRequest = "longitude"
    static let dailyRequest = "daily"
    static let hourlyRequest = "hourly"
    static let currentRequest = "current"
    
}
