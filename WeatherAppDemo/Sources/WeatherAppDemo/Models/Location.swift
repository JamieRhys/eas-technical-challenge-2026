//
//  Location.swift
//  WeatherAppDemo
//
//  Created by Jamie-Rhys Edwards on 12/12/2026.
//

import Foundation

/// Domain model for a location in the world.
struct Location {
// MARK: - Properties
    
    /// Location name. Localized following the `language` parameter, if possible
    let name: String
    
    /// Geographical WGS84 latitude of this location
    let latitude: Float
    
    /// Geographical WGS84 longitude of this location
    let longitude: Float
    
    /// Elevation above mean sea level of this location
    let elevation: Float
    
    /// Time zone using [Time Zone Database](https://en.wikipedia.org/wiki/List_of_tz_database_time_zones) definitions
    let timezone: String
    
    /// Type of this location. This follows the [GeoNames](https://www.geonames.org/export/codes.html) definitions
    let featureCode: String
    
    /// 2-Character [ISO-3166-1 alpha 2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2) definitions. E.g. `DE` for Germany
    let countryCode: String
    
    /// Country name of location. Localized following the `language` parameter, if possible
    let country: String?
    
// MARK: - Initialisation
    
    init(
        name: String,
        latitude: Float,
        longitude: Float,
        elevation: Float,
        timezone: String,
        featureCode: String,
        countryCode: String,
        country: String?
    ) {
        self.name = name
        self.latitude = latitude
        self.longitude = longitude
        self.elevation = elevation
        self.timezone = timezone
        self.featureCode = featureCode
        self.countryCode = countryCode
        self.country = country
    }
    
}
