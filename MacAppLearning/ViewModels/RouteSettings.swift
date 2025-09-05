//
//  Untitled.swift
//  DemoApp
//
//  Created by Prakash on 05/09/25.
//
import SwiftUI

class RouteSettings: ObservableObject ,Equatable{
    static func == (lhs: RouteSettings, rhs: RouteSettings) -> Bool {
        return true
    }
    
    @Published var route: Route
    
    init(route: Route) {
        self.route = route
    }
    
    func changeRoute(route:Route){
        self.route = route
    }
}
