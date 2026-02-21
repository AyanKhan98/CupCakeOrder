//
//  Order.swift
//  CupCakeOrder
//
//  Created by Ayan khan on 14/02/26.
//
import Foundation

@Observable
class Order: Codable {
    static let types = ["Chocolate", "Vanilla", "Strawberry", "Blueberry", "Red Velvet"]
    
    var type = 0
    var quantity = 0
    var specialRequest = false {
        didSet {
            sprinkles = false
            whippedCream = false
            toppings = false
        }
    }
    
    var sprinkles = false
    var whippedCream = false
    var toppings = false
    
    var houseNumber = ""
    var city = ""
    var state = ""
    var zipCode = ""
    
    var checkOutDisabled: Bool {
        return !houseNumber.isEmpty || !city.isEmpty || !state.isEmpty || !zipCode.isEmpty
    }
    
    var total: Decimal {
        let basePrice: Decimal = 3.00
        let toppingPrice: Decimal = 0.50
        
        var price: Decimal = basePrice
        
        if sprinkles { price += toppingPrice }
        if whippedCream { price += toppingPrice }
        if toppings { price += toppingPrice }
        
        return price * Decimal(quantity)
    }
    
}
