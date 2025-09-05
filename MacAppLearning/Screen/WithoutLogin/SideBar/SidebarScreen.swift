//
//  Sidebar.swift
//  DemoApp
//
//  Created by Prakash on 05/09/25.
//

import SwiftUI

struct SidebarScreen : View {
    
    @ObservedObject private var routeSetting:RouteSettings
    var selectedRoute:(_ route:Route) ->Void
    
    init(routeSetting: RouteSettings,selectedRoute:@escaping(_ route:Route) ->Void) {
        self.routeSetting = routeSetting
        self.selectedRoute = selectedRoute
    }
    
    var body: some View {
        VStack{
            VStack{
                Text("Demo Application")
                    .font(.system(size: 16))
                    .bold()
                    .padding()
            }
            .frame(maxHeight: 50)
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(.gray.opacity(0.4))
            )
            .padding()
            switch routeSetting.route {
            case .withOutLogin( _ ):
                SideBarWithOutLoginView { option in
                    self.selectedRoute(.withOutLogin(option))
                }

            case .withLogin:
                SideBarWithLoginView { option in
                    self.selectedRoute(.withLogin(option))
                }
            }
        }
    }
}

#Preview {
    NavigationStack{
//        SidebarScreen(routeSetting: RouteSettings(route: .withOutLogin(.signIn)), selectedRoute: {_ in })
        SidebarScreen(routeSetting: RouteSettings(route: .withLogin(.product)), selectedRoute: {_ in })
//        SidebarScreen()
    }
}
