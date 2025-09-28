//
//  WelcomeView.swift
//  WeatherApp
//
//  Created by Piyush Goel on 10/09/25.
//

import SwiftUI
import CoreLocationUI

struct WelcomeView: View {
    @EnvironmentObject var locationManager: LocationManager
    
    var body: some View {
        VStack {
            VStack(spacing: 20){
                Text("Welcome to the Weather App")
                    .bold().font(.title)
                Text("Please share your location to get the weather in your area")
                    .padding()
                    
            }
            .multilineTextAlignment(.center)
            .padding()
            .foregroundColor(.white)
            
            LocationButton(.shareCurrentLocation) {
                locationManager.requestLocation()
            }
            .cornerRadius(30)
            .foregroundColor(.white)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(hue: 0.593, saturation: 0.919, brightness: 0.4))
    }
}

#Preview {
    WelcomeView()
}
