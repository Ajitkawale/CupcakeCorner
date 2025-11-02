//
//  Order.swift
//  CupcakeCorner
//
//  Created by Ajit Kawale on 31/10/25.
//

import SwiftUI

@Observable
class Order: Codable {
    static let types = ["Vanilla", "Strawberry", "Chocolate", "Rainbow"]
    
    // MARK: - Cupcake options
    var type = 0 { didSet { save() } }
    var quantity = 3 { didSet { save() } }
    
    var specialRequestEnabled = false {
        didSet {
            if specialRequestEnabled == false {
                extraFrosting = false
                addSprinkles = false
            }
            save()
        }
    }
    
    var extraFrosting = false { didSet { save() } }
    var addSprinkles = false { didSet { save() } }
    
    // MARK: - Delivery details
    var name = "" { didSet { save() } }
    var streetAddress = "" { didSet { save() } }
    var city = "" { didSet { save() } }
    var zip = "" { didSet { save() } }
    
    // MARK: - Address validation
    var hasValidAddress: Bool {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedStreet = streetAddress.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedCity = city.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedZip = zip.trimmingCharacters(in: .whitespacesAndNewlines)
        
        return !trimmedName.isEmpty &&
               !trimmedStreet.isEmpty &&
               !trimmedCity.isEmpty &&
               !trimmedZip.isEmpty
    }
    
    // MARK: - Cost calculation
    var cost: Double {
        var cost = Double(quantity) * 2
        cost += Double(type) / 2
        if extraFrosting { cost += Double(quantity) }
        if addSprinkles { cost += Double(quantity) / 2 }
        return cost
    }
    
    // MARK: - Persistence
    func save() {
        if let encoded = try? JSONEncoder().encode(self) {
            UserDefaults.standard.set(encoded, forKey: "SavedOrder")
        }
    }
    
    static func loadSaved() -> Order {
        if let savedData = UserDefaults.standard.data(forKey: "SavedOrder"),
           let decoded = try? JSONDecoder().decode(Order.self, from: savedData) {
            return decoded
        } else {
            return Order()
        }
    }
    
    // Default initializer
    init() { }
}
