//
//  SideBarWithLoginView.swift
//  DemoApp
//
//  Created by Prakash on 05/09/25.
//

import SwiftUI

struct SideBarWithLoginView: View {
    private let arrSideBar = WithLoginOptions.allCases
    private var selectedRoute:(_ route: WithLoginOptions)->Void
    init(selectedRoute:@escaping (_ route: WithLoginOptions)->Void) {
        self.selectedRoute = selectedRoute
    }
    var body: some View {
        List {
            ForEach(arrSideBar,id: \.self){ text in
                Text(text.rawValue.capitalized)
                    .font(.system(size: 16))
                    .padding(.bottom,5)
                    .onTapGesture {
                        self.selectedRoute(text)
                    }
            }
        }
        
    }
}

#Preview {
    SideBarWithLoginView(selectedRoute: {_ in})
}
