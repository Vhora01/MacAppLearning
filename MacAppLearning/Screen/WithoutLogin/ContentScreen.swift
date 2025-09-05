//
//  ContentScreen.swift
//  DemoApp
//
//  Created by Prakash on 05/09/25.
//

import SwiftUI

struct ContentScreen : View {
    
    @ObservedObject private var routeSetting : RouteSettings
    
    init(routeSetting: RouteSettings) {
        self.routeSetting = routeSetting
    }
    
    var body: some View {
        VStack{
            switch routeSetting.route {
            case .withOutLogin(let withOutLoginOptions):
                withOutLoginOptions.body
            case .withLogin(let withLoginOptions):
                withLoginOptions.body
            }
        }
    }
}

#Preview {
    NavigationStack{
        ContentScreen(routeSetting: RouteSettings(route: .withLogin(.product)))
    }
}
