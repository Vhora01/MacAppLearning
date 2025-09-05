//
//  APIManager.swift
//  DemoApp
//
//  Created by Prakash on 05/09/25.
//

import Foundation

class APIManager{
    static let shared = APIManager()
    private init(){}
    
//    func getProducts() async throws -> [Product] {
//        let (data,response) = try await URLSession.shared.data(from: Constant.productURL)
//        guard let urlResponse = response as? HTTPURLResponse,
//              urlResponse.statusCode == 200 else {
//            throw URLError(.badServerResponse)
//        }
//        let arrProduct = try JSONDecoder().decode([Product].self, from: data)
//        print(arrProduct)
//        return arrProduct
//    }
    
    func getProduct(completion:@escaping (_ arr:[Product]?,_ error:Error?)->Void) {
        URLSession.shared.dataTask(with: URL(string: "https://fakestoreapi.com/products")!  ) { data, response, error in
            guard let data = data , error == nil else {
                completion(nil,error)
                return
            }
            do {
                let decodedData = try JSONDecoder().decode([Product].self, from: data)
                //DispatchQueue.main.async { // Update UI on the main thread
                    completion(decodedData,nil)
                //}
            } catch {
                print("Error decoding JSON: \(error)")
            }
        }.resume()
    }
}
