//
//  HomeScreen.swift
//  DemoApp
//
//  Created by Prakash on 05/09/25.
//

import SwiftUI

struct HomeScreen : View {
    @EnvironmentObject var routeSettings: RouteSettings

    var body: some View {
        NavigationView {
            SidebarScreen(routeSetting: routeSettings, selectedRoute: { option in
                routeSettings.route = option
            })

            ContentScreen(routeSetting: routeSettings)
        }
    }
}

#Preview {
    NavigationStack{
        HomeScreen()
            .environmentObject(RouteSettings(route: .withOutLogin(.signIn)))
//        HomeScreen()
//            .environmentObject(RouteSettings(route: .withLogin(.product)))
    }
}
