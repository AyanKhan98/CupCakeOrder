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
            Section{
                NavigationLink("Checkout"){
                    Checkout(order: order)
                    
                }
                .disabled(order.checkOutDisabled == false)
            }
            .navigationTitle("Delivery Details")
            .navigationBarTitleDisplayMode( .inline)
        }
    }
    
}

#Preview {
    AddressView(order: Order())
}
