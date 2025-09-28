//
//  WeatherManager.swift
//  WeatherApp
//
//  Created by Piyush Goel on 13/09/25.
//
//  API KEY : e47774140dfb2bb6b62bb81fb980bca5

import Foundation
import CoreLocation

class WeatherManager {
    func getCurrentWeather (_ latitude: CLLocationDegrees, _ longitude: CLLocationDegrees) async throws -> ResponseBody {
        guard let url = URL(
            string: "https://api.openweathermap.org/data/2.5/weather?lat=\(latitude)&lon=\(longitude)&appid=e47774140dfb2bb6b62bb81fb980bca5"
        ) else {
            fatalError("Missing URL")
        }
        
        let urlRequest = URLRequest(url: url)
        
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        
        guard (response as? HTTPURLResponse)?.statusCode == 200 else { fatalError("Error fetching weather data") }
        
        let decodedData = try JSONDecoder().decode(ResponseBody.self, from: data)
                
        return decodedData
    }
}

struct ResponseBody: Decodable {
    var coord: CoordinatesResponse
    var weather: [WeatherResponse]
    var main: MainResponse
    var name: String
    var wind: WindResponse

    struct CoordinatesResponse: Decodable {
        var lon: Double
        var lat: Double
    }

    struct WeatherResponse: Decodable {
        var id: Double
        var main: String
        var description: String
        var icon: String
    }

    struct MainResponse: Decodable {
        var temp: Double
        var feels_like: Double
        var temp_min: Double
        var temp_max: Double
        var pressure: Double
        var humidity: Double
    }
    
    struct WindResponse: Decodable {
        var speed: Double
        var deg: Double
    }
}

extension ResponseBody.MainResponse {
    var feelsLike: Double { return feels_like - 273 }
    var tempMin: Double { return temp_min - 273 }
    var tempMax: Double { return temp_max - 273 }
}
