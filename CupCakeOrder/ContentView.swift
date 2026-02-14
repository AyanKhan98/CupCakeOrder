//
//  ContentView.swift
//  CupCakeOrder
//
//  Created by Ayan khan on 14/02/26.
//

import SwiftUI

struct ContentView: View {
    @State private var order = Order()
    var body: some View {
        NavigationStack{
            Form {
                Section{
                    Picker("Cupcake Flavor", selection: $order.type){
                        ForEach(Order.types.indices, id: \.self)
                        {
                            Text(Order.types[$0])
                        }
                    }
                    Stepper("Number of cakes \(order.quantity)", value: $order.quantity, in: 1...10)
                }
                Section{
                    Toggle("Any special request", isOn: $order.specialRequest.animation())
                    
                    if order.specialRequest{
                        Toggle("Add whipped cream", isOn: $order.whippedCream.animation())
                        Toggle("Add sprinkles", isOn: $order.sprinkles.animation())
                        Toggle("Add toppings", isOn: $order.toppings.animation())
                    }
                }
                
                Section{
                    NavigationLink("Address details") {
                        AddressView(order: order)
                    }
                }
            }
            .navigationTitle("CupCake Corner")
        }
    }
}

#Preview {
    ContentView()
}
