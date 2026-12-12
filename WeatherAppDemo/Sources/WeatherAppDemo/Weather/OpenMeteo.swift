//
//  OpenMeteo.swift
//  WeatherAppDemo
//
//  Created by Jamie-Rhys Edwards on 10/12/2026.
//

import Foundation
import OpenMeteoSdk
import OSLog

struct OpenMeteo {
// MARK: - Properties
    
    private let decoder = {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .secondsSince1970
        return decoder
    }()
    
    enum EndPoint {
        /// Used to get data for a given location
        ///
        /// - Parameters:
        ///     - name: The name of the location in `String` format
        case geocode(name: String, resultCount: Int = 10)
        
        
        case weather(lat: Float, long: Float)
        
        var url: URLRequest {
            switch self {
                case .geocode(let name, let resultCount):
                    let queries: [URLQueryItem] = [
                        URLQueryItem(name: "name", value: "\(name)"),
                        URLQueryItem(name: "count", value: "\(resultCount)"),
                        URLQueryItem(name: "language", value: "en"),
                        URLQueryItem(name: "timeformat", value: "unixtime")
                    ]
                    
                    var urlComponents = URLComponents()
                    urlComponents.scheme = URLStrings.urlScheme
                    urlComponents.host = "\(URLStrings.geoCodingPrefix)\(URLStrings.urlDomain)"
                    urlComponents.path = "\(URLStrings.versionPath)\(URLStrings.geoCodingPath)"
                    urlComponents.queryItems = queries
                    
                    return URLRequest(url: urlComponents.url!)
                case .weather(let lat, let long):
                    let queries: [URLQueryItem] = [
                        URLQueryItem(name: "latitude", value: lat.formatted()),
                        URLQueryItem(name: "longitude", value: long.formatted()),
                        URLQueryItem(name: "hourly", value: "temperature_2m"),
                        URLQueryItem(name: "current", value: "weather_code")
                    ]
                    
                    var urlComponents = URLComponents()
                    urlComponents.scheme = URLStrings.urlScheme
                    urlComponents.host = URLStrings.urlDomain
                    urlComponents.path = "\(URLStrings.versionPath)\(URLStrings.weatherPath)"
                    urlComponents.queryItems = queries
                    urlComponents.queryItems?.append(URLQueryItem(name: "format", value: URLStrings.urlPostfix))
                    
                    return URLRequest(url: urlComponents.url!)
            }
        }
    }
    
// MARK: - Initialisation
    
    init() {}
    
// MARK: - Functions
    
    func fetchGeocodeData(name: String, resultCount: Int = 1) async -> (data: [GeoCoding]?, error: ErrorResponse?) {
        do {
            let (data, response) = try await URLSession.shared.data(for: EndPoint.geocode(name: name).url)
            
            // Catch any errors that may have been returned to us from the API
            if let response = response as? HTTPURLResponse, response.statusCode != 200 {
                let error = try? decoder.decode(ErrorResponse.self, from: data)
                let errorReason = error?.reason ?? "Unknown reason"
                
                Logger.statistics.error("Open-Mateo Server Error: \(errorReason)")
                return (nil, ErrorResponse(error: true, reason: errorReason))
            }
            
            let result = try decoder.decode(GeoCodingResponse.self, from: data)
            return (result.results, nil)
        } catch {
            Logger.statistics.error("Open-Mateo Request Error: \(error)")
            return(nil, ErrorResponse(error: true, reason: error.localizedDescription))
        }
    }
}

struct TestOpenMeteo {
    init() async {
        do {
            guard let coords = try await getGeoCoords(name: "Cardiff") else {
                throw NSError(domain: "Open-Mateo", code: 999)
            }
            
            try await getWeatherInfo(coords: coords)
        } catch {
            Logger.statistics.error(error.localizedDescription)
        }
    }
    
    private func getGeoCoords(name: String) async throws -> (latitude: Float, longitude: Float)? {
        let responses = await OpenMeteo().fetchGeocodeData(name: "Cardiff")
        
        if let error = responses.error {
            Logger.statistics.error("Error found: \(error.reason)")
            return nil
        } else if let data = responses.data {
            let result = data[0]
            return (latitude: abs(result.latitude), longitude: abs(result.longitude))
        }
        
        return nil
    }
    
    private func getWeatherInfo(coords: (latitude: Float, longitude: Float)) async throws {
        let weatherUrl = OpenMeteo.EndPoint.weather(lat: coords.latitude, long: coords.longitude).url
        
        let weatherResponses = try await WeatherApiResponse.fetch(url: weatherUrl.url!)
        
        let response = weatherResponses[0]
        
        let latitude = response.latitude
        let longitude = response.longitude
        let elevation = response.elevation
        let utcOffsetSeconds = response.utcOffsetSeconds
        
        Logger.statistics.info("Coordinates: \(abs(latitude))°\(latitude < 0 ? "S" : "N") \(abs(longitude))°\(longitude < 0 ? "W" : "E")")
        Logger.statistics.info("Elevation: \(elevation)m asl")
        Logger.statistics.info("Timezone difference to GMT+0: \(utcOffsetSeconds)s")
        
        let current = response.current!
        let hourly = response.hourly!
        
        let data = Weather(
            current: .init(
                time: Date(timeIntervalSince1970: TimeInterval(current.time + Int64(utcOffsetSeconds))),
                weatherCode: current.variables(at: 0)!.value
            ),
            hourly: .init(
                time: hourly.getDateTime(offset: utcOffsetSeconds),
                temperature2m: hourly.variables(at: 0)!.values
            )
        )
        
        let dateFormatter = DateFormatter()
        dateFormatter.timeZone = .gmt
        dateFormatter.dateFormat = "yyyy-MM-dd HH:mm"
        
        Logger.statistics.info("Current weather code: \(data.current.weatherString), at \(data.current.time)")
        
        for (i, date) in data.hourly.time.enumerated() {
            Logger.statistics.info(dateFormatter.string(from: date))
            Logger.statistics.info(data.hourly.temperature2m[i].formatted())
        }
    }
}
