//
//  Weather.swift
//  WeatherAppDemo
//
//  Created by Jamie-Rhys Edwards on 10/12/2026.
//

import Foundation

struct Weather {
//    let daily: Daily
    let current: Current
    let hourly: Hourly
    
    struct Daily {
        let time: [Date]
        let temperature2mMin: [Float]
        let temperature2mMax: [Float]
        let sunrise: [Date]
        let sunset: [Date]
    }

    /// A list of weather variables 
    struct Current {
        let time: Date
        let temperature2m: Float
        let weatherCode: Float
        let windSpeed10m: Float
        let precipitation: Float
        let windDirection10m: Float
    }
    
    struct Hourly {
        let time: [Date]
        let temperature2m: [Float]
    }
}
