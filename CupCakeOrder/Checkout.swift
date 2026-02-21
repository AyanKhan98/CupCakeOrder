//
//  Checkout.swift
//  CupCakeOrder
//
//  Created by Ayan khan on 14/02/26.
//

import SwiftUI

struct Checkout: View {
    var order: Order
    @State private var confirmationMessage: String = ""
    @State private var showConfirmation: Bool = false
    var body: some View {
        ScrollView{
            VStack{
                AsyncImage(url: URL(string: "https://hws.dev/img/cupcakes@3x.jpg"), scale: 3){
                    image in
                    image
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    ProgressView()
                }
            }
            
            
            Text("Your Or for \(order.quantity) is $\(order.total)")
            
            Button("Place Order"){
                Task{
                    await placeOrder()
                }
            }
            .navigationTitle("Checkout")
            .navigationBarTitleDisplayMode(.inline)
            .scrollBounceBehavior(.basedOnSize)
            .alert("Thank you", isPresented: $showConfirmation) {
                Button("OK"){
                    
                }
                
            } message: {
                Text(confirmationMessage)
            }
        }
    }
    
    func placeOrder() async {
        guard let encoded = try? JSONEncoder().encode(order) else {
            print("failed to encode order")
            return
        }
        
        let url = URL(string: "https://reqres.in/api/cupcakes")
        var request = URLRequest(url: url!)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        do{
            let (data, _) = try await URLSession.shared.upload(for: request, from: encoded)
                
            let decoded = try? JSONDecoder().decode(Order.self, from: data)
            print(decoded!)
            if (decoded != nil)
            {
                confirmationMessage = "Your order for \(decoded!.quantity) is $\(decoded!.total)"
            }
            showConfirmation = true
            }
        catch {
            print("Checkout failed \(error.localizedDescription)")
        }
    }
}

#Preview {
    Checkout(order: Order())
}
