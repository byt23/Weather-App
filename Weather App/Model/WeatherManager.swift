//
//  WeatherManager.swift
//  Weather App
//
//  Created by BERKAY TURAN on 15.10.2025.
//


import Foundation
import CoreLocation

struct Weather {
    let temperature: Double
    let symbolName: String
}

class WeatherManager {
    
    
    func fetchWeather(cityName: String) async throws -> Weather? {
        
        let temp = Double(Int.random(in: 15...30))
        let symbols = ["sun.max", "cloud.rain", "cloud.sun", "snow"]
        let symbol = symbols.randomElement() ?? "sun.max"
        return Weather(temperature: temp, symbolName: symbol)
    }
    
    func fetchWeather(for location: CLLocation) async throws -> Weather {
        
        let temp = Double(Int.random(in: 15...30))
        let symbols = ["sun.max", "cloud.rain", "cloud.sun", "snow"]
        let symbol = symbols.randomElement() ?? "sun.max"
        return Weather(temperature: temp, symbolName: symbol)
    }
}
