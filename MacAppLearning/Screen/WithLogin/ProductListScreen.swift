//
//  ProductListScreen.swift
//  DemoApp
//
//  Created by Prakash on 05/09/25.
//

import SwiftUI

struct ProductListScreen: View {
    @State private  var arrProduct : [Product] = []
    
    var body: some View {
            List(arrProduct) { product in
                LazyVStack(alignment:.leading){
                    HStack(alignment:.top){
                        AsyncImage(url: product.imageURL) { image in
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 100,height: 100)
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 100,height: 100)
                        Text(product.title)
                    }
                    .clipShape(
                        RoundedRectangle(cornerRadius: 10)
                    )
                    
                }
                .padding()
            }
            .onAppear {
                ProductViewModel().getProducts { arrProduct in
                    self.arrProduct = arrProduct
                }
        }
    }
}

#Preview {
    ProductListScreen()
}
