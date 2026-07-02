//
//  row.swift
//  eSewaPaymentIntegrationInSwiftUI
//
//  Created by Prakash Maharjan on 22/06/2026.
//

import SwiftUI
struct CartItemRow: View {
    var item: String
    var price: Int
    var body: some View {
        
        HStack{
            Text(item)
            Spacer()
            Text("\(price)")
        }
    }
}
