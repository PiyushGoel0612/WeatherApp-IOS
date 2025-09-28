//
//  LoadingView.swift
//  WeatherApp
//
//  Created by Piyush Goel on 12/09/25.
//

import SwiftUI

struct LoadingView: View {
    var body: some View {
        VStack{
            ProgressView()
                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                .frame(maxWidth:.infinity, maxHeight: .infinity)
        }
        .background(Color(hue: 0.593, saturation: 0.919, brightness: 0.4))
    }
}

#Preview {
    LoadingView()
}
