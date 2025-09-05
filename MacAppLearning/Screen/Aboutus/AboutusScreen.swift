//
//  AboutusScreen.swift
//  DemoApp
//
//  Created by Prakash on 06/09/25.
//

import SwiftUI

struct AboutusScreen : View {
    var body: some View {
        VStack(spacing:20){
            Text("About us")
                .font(.system(size: 20))
                .bold()
            Text("This application has been created just for learning purpose")
        }
        .frame(maxWidth: .infinity,maxHeight: .infinity)
    }
}

#Preview {
    NavigationStack{
        AboutusScreen()
    }
}
