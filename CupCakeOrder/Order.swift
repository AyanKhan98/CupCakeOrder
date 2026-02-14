//
//  Order.swift
//  CupCakeOrder
//
//  Created by Ayan khan on 14/02/26.
//
import Foundation

@Observable
class Order {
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
    
}
