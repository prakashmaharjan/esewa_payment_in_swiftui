# eSewa SDK Payment Demo (SwiftUI iOS)

A simple **SwiftUI** demo application that demonstrates how to integrate the **eSewa iOS SDK** for accepting payments in an iOS application.

This project shows how to:

- ✅ Integrate the eSewa SDK
- ✅ Initialize the SDK in a SwiftUI application
- ✅ Launch the eSewa payment screen
- ✅ Handle successful payments
- ✅ Handle payment failures/errors
- ✅ Pass product information to the SDK

> **Note**
>
> This project uses the **Development (Sandbox)** environment. Switch to `.production` before publishing your application.

---

## Screenshots

> Add your screenshots here.

| Cart | Payment |
|------|---------|

| ![](screenshots/Screenshot.png) |

---

# Requirements

- iOS 15+
- Xcode 15+
- Swift 5+
- SwiftUI

---

# Installation

## 1. Add the eSewa SDK

Install the official **EsewaSDK** into your project.

(Use the installation method provided by the official eSewa documentation.)

---

## 2. Load eSewa Fonts

Because the SDK uses custom fonts, load them during app launch.

```swift
@main
struct eSewaPaymentIntegrationInSwiftUIApp: App {

    init() {
        UIFont.loadFonts()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
```

---

# Payment Manager

Create a payment manager that conforms to `EsewaSDKPaymentDelegate`.

```swift
class PaymentManager: NSObject, ObservableObject, EsewaSDKPaymentDelegate
```

Initialize the SDK:

```swift
let esewa = EsewaSDK(
    inViewController: rootVC,
    environment: .development,
    delegate: self
)
```

For production:

```swift
environment: .production
```

---

# Initiate Payment

```swift
paymentManager.initiatePayment(
    amount: "100",
    productName: "My Product",
    productId: UUID().uuidString
)
```

The demo passes:

- Merchant ID
- Merchant Secret
- Product Name
- Product ID
- Product Amount
- Callback URL

---

# Success Callback

```swift
func onEsewaSDKPaymentSuccess(info: [String: Any]) {
    print(info)
}
```

Example response:

```json
{
    "productId": "1999",
    "productName": "iOS SDK Payment",
    "totalAmount": "25.0",
    "code": "00",
    "transactionDetails": {
        "referenceId": "0004VZR",
        "status": "COMPLETE"
    }
}
```

---

# Error Callback

```swift
func onEsewaSDKPaymentError(errorDescription: String) {
    print(errorDescription)
}
```

---

# Demo Flow

```
User opens app
      ↓
Cart displayed
      ↓
Tap "Pay with eSewa"
      ↓
SDK Payment Screen
      ↓
Complete Payment
      ↓
Success / Error Callback
```

---

# Security Notice

⚠️ **Do not hardcode production credentials inside your application.**

For production:

- Store merchant credentials securely on your backend.
- Never expose your Merchant Secret in the app.
- Verify every payment from your server using the callback/verification APIs provided by eSewa.

The credentials used in this demo are intended **only for development/testing**.

---

# Project Structure

```
.
├── App.swift
├── ContentView.swift
├── PaymentManager.swift
├── CartItem.swift
└── README.md
```

---

# Official Documentation

For complete SDK documentation, visit:

https://developer.esewa.com.np/pages/iOS

---

# License

This project is provided for educational and demonstration purposes.

---

## Author

Made with ❤️ using **SwiftUI** and **eSewa SDK**.
