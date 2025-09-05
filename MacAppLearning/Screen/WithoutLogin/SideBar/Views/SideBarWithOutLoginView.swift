//
//  SideBarWithLoginView.swift
//  DemoApp
//
//  Created by Prakash on 05/09/25.
//

import SwiftUI

struct SideBarWithOutLoginView: View {
    private let arrSideBar = WithOutLoginOptions.allCases
    private var selectedRoute:(_ route: WithOutLoginOptions)->Void
    init(selectedRoute:@escaping (_ route: WithOutLoginOptions)->Void) {
        self.selectedRoute = selectedRoute
    }
    var body: some View {
        List {
            ForEach(arrSideBar,id: \.self){ text in
                Text(text.rawValue.capitalized)
                    .font(.system(size: 16))
                    .padding([.bottom,.top],5)
                    .padding([.leading,.trailing],20)
                    
                    .onTapGesture {
                        self.selectedRoute(text)
                    }
            }
        }
        
    }
}

#Preview {
    SideBarWithOutLoginView(selectedRoute: { _ in})
}
