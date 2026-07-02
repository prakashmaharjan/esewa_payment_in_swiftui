//
//  ContentView.swift
//  eSewaPaymentIntegrationInSwiftUI
//
//  Created by Prakash Maharjan on 22/06/2026.
//

import SwiftUI

struct ContentView: View {
    let cartItems = [
            CartItem(product: "Grocery", price: 50),
            CartItem(product: "Milk", price: 20),
            CartItem(product: "Egg", price: 30)
        ]

 
    @StateObject private var paymentManager = PaymentManager()
    var body: some View {
    
        NavigationView{
            VStack{
                List(cartItems, id: \.product){ item in
                    CartItemRow(item: item.product, price: item.price);
                }.navigationTitle("Cart Items")
                
                Text("Total: NRs. \(getTotal())")
               
                Button{
                    paymentManager.initiatePayment(amount: "\(getTotal())", productName: "My Products", productId: UUID().uuidString
        
                )
                }label: {
                        HStack{
                            Image(systemName: "cart.circle")
                                .font(.title)
                            Text("Pay with eSewa").font(.title)
                        }
                }
            }


        }
    }
    
    
    func getTotal() -> Int {
        cartItems.reduce(0) { $0 + $1.price }
    }
    
}

#Preview {
    ContentView()
}
