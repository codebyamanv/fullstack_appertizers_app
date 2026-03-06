//
//  Appetizer.swift
//  Appetizers
//
//  Created by Aman Verma on 04/03/26.
//

import Foundation

struct Appetizer: Decodable, Identifiable {
    
    let id: String
    let name: String
    let imageURL: String
    let price: Double
    let description: String
    let calories: Int
    let protein: Int
    let carbs: Int
    
    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case name
        case imageURL
        case price
        case description
        case calories
        case protein
        case carbs
    }
}

struct AppetizerResponse: Decodable {
    let success: Bool
    let statusCode: Int
    let message: String
    let data: [Appetizer]
    let timestamp: String
}

struct MockData {
    static let sampleAppetizers = Appetizer(id:"001", name:"sample appetizer", imageURL: "https://via.placeholder.com/150", price: 10.99, description: "This is a sample description", calories: 200, protein: 10, carbs: 20)
    
    static let appetizers = [sampleAppetizers, sampleAppetizers, sampleAppetizers, sampleAppetizers]
}
