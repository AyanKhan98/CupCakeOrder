//
//  Order.swift
//  CupCakeOrder
//
//  Created by Ayan khan on 14/02/26.
//
import Foundation

@Observable
class Order: Codable {
    enum CodingKeys: String, CodingKey {
        case _type = "type"
        case _quantity = "quantity"
        case _specialRequest = "special_request"
        case _sprinkles = "sprinkles"
        case _whippedCream = "whipped_cream"
        case _toppings = "toppings"
        case _houseNumber = "house_number"
        case _city = "city"
        case _state = "state"
        case _zipCode = "zip_code"
    }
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
