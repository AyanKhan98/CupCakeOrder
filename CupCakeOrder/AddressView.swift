//
//  AddressView.swift
//  CupCakeOrder
//
//  Created by Ayan khan on 14/02/26.
//

import SwiftUI

struct AddressView: View {
    @Bindable var order: Order
    var body: some View {
        Form{
            Section{
                TextField("House Number", text: $order.houseNumber)
                TextField("City", text: $order.city)
                TextField("Zip Code", text: $order.zipCode)
                TextField("State", text: $order.state)
            }
            
            NavigationLink("Checkout"){
                Checkout()
            }
        
        }
    }
    
}

#Preview {
    AddressView(order: Order())
}
