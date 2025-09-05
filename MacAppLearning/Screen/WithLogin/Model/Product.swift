//
//  Product.swift
//  DemoApp
//
//  Created by Prakash on 05/09/25.
//

import Foundation

struct Product : Codable,Identifiable{
    let id : Int
    let title :String
    let price : Double
    let description : String
    let category : String
    let image:String
    
    var productPrice: String {
        String(format: "%2.f", price)
    }
    var imageURL:URL? {
        URL(string: image)
    }
}
