//
//  paymenentmanager.swift
//  eSewaPaymentIntegrationInSwiftUI
//
//  Created by Prakash Maharjan on 22/06/2026.
//
import SwiftUI
import EsewaSDK
import Combine
class PaymentManager: NSObject, ObservableObject, EsewaSDKPaymentDelegate {
    func initiatePayment(amount: String, productName: String, productId: String) {
        
        // Find the root view controller of your app
        guard let rootVC = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
            .first?.windows.first?.rootViewController else { return }
        
        // Initialize and present SDK directly from the root
        let esewa = EsewaSDK(inViewController: rootVC, environment: .development, delegate: self)
        // for production. use environment = .production
        
        esewa.initiatePayment(
            merchantId: "JB0BBQ4aD0UqIThFJwAKBgAXEUkEGQUBBAwdOgABHD4DChwUAB0R",
            /* replace merchantId and merchantSecret with your accounts live merchant id and merchant secret for production. These are the values provided by eSewa for develelpment/test mode. https://developer.esewa.com.np/pages/iOS#overview.
             
             Also note that never store secrets or important keys etc inside the app binary at all; instead, manage sensitive requests through a secure proxy server or fetch keys dynamically at runtime
             */
            
            
            merchantSecret: "BhwIWQQADhIYSxILExMcAgFXFhcOBwAKBgAXEQ==",
            productName: productName,
            productAmount: amount,
            productId: productId,
            callbackUrl: "https://example.com", paymentProperties: [:] // call back url is needed in order to verify payment
            
            //for more detail info, please visit eSewa offcial document here: https://developer.esewa.com.np/pages/iOS
            
            
        )
    }
    
    // Called when the payment is success. Info contains the detail of transaction.
    func onEsewaSDKPaymentSuccess(info: [String: Any]) {
        print("Success Info: \(info)")
        
        /*
         //Sample Success Response
         [
        {
            "productId": "1999",
            "productName": "Android SDK Payment",
            "totalAmount": "25.0",
            "code": "00",
            "message": {
                "technicalSuccessMessage": "Your transaction has been completed.",
                "successMessage": "Your transaction has been completed."
            },
            "transactionDetails": {
                "date": "Mon Dec 26 12:58:14 NPT 2022",
                "referenceId": "0004VZR",
                "status": "COMPLETE"
            },
            "merchantName": "Android SDK Payment"
        }
    ]
         */
        
    }
    // Called when there is error with the description of the error.
    func onEsewaSDKPaymentError(errorDescription: String) {
        print("Esewa Payment Error: \(errorDescription)")
    }
}
