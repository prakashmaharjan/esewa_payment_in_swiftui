//
//  eSewaPaymentIntegrationInSwiftUIApp.swift
//  eSewaPaymentIntegrationInSwiftUI
//
//  Created by Prakash Maharjan on 22/06/2026.
//

import SwiftUI
import EsewaSDK

@main
struct eSewaPaymentIntegrationInSwiftUIApp: App {
    
    init() {
            UIFont.loadFonts() // this line is needed as eSewa uses custom font in eSewaPayment controller. So for loading custom font this line is needed.
        }
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
