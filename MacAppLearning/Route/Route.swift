//
//  Route.swift
//  DemoApp
//
//  Created by Prakash on 05/09/25.
//

import Foundation
import SwiftUI

enum Route{
    case withOutLogin(WithOutLoginOptions)
    case withLogin(WithLoginOptions)
}

enum WithOutLoginOptions : String, View,CaseIterable{
    case signIn
    case signUp
    case aboutus
//    case contactus
    
    var body: some View {
        switch self {
        case .signIn:
            SignInScreen()
        case .signUp:
            SignupScreen()
        case .aboutus:
            AboutusScreen()
        }
    }
}

enum WithLoginOptions : String,View,CaseIterable{
    case product
    
    var body: some View{
        switch self {
        case .product:
            ProductListScreen()
        }
    }
    
}
