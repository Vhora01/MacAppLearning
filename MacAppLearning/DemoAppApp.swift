//
//  DemoAppApp.swift
//  DemoApp
//
//  Created by Prakash on 05/09/25.
//

import SwiftUI

@main
struct DemoAppApp: App {
    var body: some Scene {
        WindowGroup {
            HomeScreen()
                .environmentObject(RouteSettings(route: .withOutLogin(.signIn)))
//            ProductListScreen()
        }
    }
}
