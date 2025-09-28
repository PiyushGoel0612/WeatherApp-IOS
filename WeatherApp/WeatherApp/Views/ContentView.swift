//
//  ContentView.swift
//  WeatherApp
//
//  Created by Piyush Goel on 10/09/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject var locationManager = LocationManager()
    
    var weatherManager = WeatherManager()
    @State var weather: ResponseBody?
    
    var body: some View {
        
        VStack {
            if let location = locationManager.location {
                if let weather = weather {
                    WeatherView(weather: weather)
                } else {
                    LoadingView()
                        .task{
                            do {
                                try await weather = weatherManager.getCurrentWeather(location.latitude, location.longitude)
                            } catch {
                                print("Error getting weather !!")
                            }
                        }
                }
            } else {
                if locationManager.isLoading {
                    LoadingView()
                }
                else {
                    VStack {
                        WelcomeView()
                            .environmentObject(locationManager)
                    }
                    .background(Color(hue: 0.593, saturation: 0.919, brightness: 0.4))
                    .preferredColorScheme(.dark)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
