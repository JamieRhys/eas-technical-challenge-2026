//
//  GeoCoding.swift
//  WeatherAppDemo
//
//  Created by Jamie-Rhys Edwards on 10/12/2026.
//

import Foundation

struct GeoCodingResponse: Decodable, Hashable {
    var results: [GeoCoding]
}

struct GeoCoding: Decodable, Hashable {
    /// Unique ID for this location
    let id: Int
    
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
    
    /// Unique ID for this country
    let countryId: Int?
    
    /// Number of inhabitants
    let population: Int?
    
    /// List of postcodes for this location
    let postcodes: [String]?
    
    
    /// Name of the hierarchical administrative areas this location resides in.
    let admin1: String?
    
    /// Unique ID for the administrative area
    let admin1Id: Int?
    
    /// Name of the hierarchical administrative areas this location resides in.
    let admin2: String?
    
    /// Unique ID for the administrative area
    let admin2Id: Int?
    
    /// Name of the hierarchical administrative areas this location resides in.
    let admin3: String?
    
    /// Unique ID for the administrative area
    let admin3Id: Int?
    
    /// Name of the hierarchical administrative areas this location resides in.
    let admin4: String?
    
    /// Unique ID for the administrative area
    let admin4Id: Int?
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case latitude
        case longitude
        case elevation
        case population
        case featureCode = "feature_code"
        case country
        case countryCode = "country_code"
        case countryId = "country_id"
        case timezone
        case postcodes
        case admin1
        case admin2
        case admin3
        case admin4
        case admin1Id = "admin1_id"
        case admin2Id = "admin2_id"
        case admin3Id = "admin3_id"
        case admin4Id = "admin4_id"
    }
}
