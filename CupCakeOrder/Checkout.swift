//
//  Checkout.swift
//  CupCakeOrder
//
//  Created by Ayan khan on 14/02/26.
//

import SwiftUI
struct APIResponse: Decodable {
    let data: ResponseOrderWrapper<Order>
}

struct OrderWrapper<T: Encodable>: Encodable {
    let data: T
}
struct ResponseOrderWrapper<T: Encodable>: Encodable, Decodable {
    let id: String
    let collection_id: String
    let project_id: Int
    let app_user_id: Int?
    let created_by: Int
    let created_at: String
    let updated_at: String
    let deleted_at: String?
    let data: Order
}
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
        let wrapped = OrderWrapper<Order>(data: order )
        guard let encoded = try? JSONEncoder().encode(wrapped) else {
            print("failed to encode order")
            return
        }
        
        let url = URL(string: "https://reqres.in/api/collections/echoes/records")
        var request = URLRequest(url: url!)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("pro_abcf1e258c199608fe09fa3a9090d215c4d964765849b633", forHTTPHeaderField: "x-api-key")
        print("encoded data")
        print(encoded.base64EncodedData())
        do{
            let (data, response) = try await URLSession.shared.upload(for: request, from: encoded)
                
            guard let httpResponse = response as? HTTPURLResponse else {
                    print("Invalid response")
                    return
                }
                
                print("Status code:", httpResponse.statusCode)
                
                if !(200...299).contains(httpResponse.statusCode) {
                    let errorBody = String(data: data, encoding: .utf8) ?? "No error body"
                    print("Server error:", errorBody)
                    return
                }
                
            let decoded = try? JSONDecoder().decode(APIResponse.self, from: data)
            let order = decoded?.data.data
            print(order!)
            if (order != nil)
            {
                confirmationMessage = "Your order for \(order!.quantity) \(Order.types[order!.type]) cakes is $\(order!.total)"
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
