//
//  ProductViewModel.swift
//  DemoApp
//
//  Created by Prakash on 05/09/25.
//

import Foundation
import SwiftUI

class ProductViewModel : ObservableObject{
//    @Published var arrProduct : [Product] = []
//    func getProducts() async  {
//        await MainActor.run { // Ensure UI updates are on MainActor
//            do{
//                self.arrProduct = try await APIManager.shared.getProducts()
//            }catch{
//                
//            }
//        }
//        
//        
//    }
    func getProducts(completion:@escaping (_ arrProduct : [Product])->Void){
        APIManager.shared.getProduct { arr, error in
            guard let arr = arr , error == nil else {return}
            DispatchQueue.main.async {
                completion(arr)
            }
        }
    }
    
}
