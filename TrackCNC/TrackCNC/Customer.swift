//
//  Customer.swift
//  TrackCNC
//
//  Created by Sunny Chen on 12/2/24.
//


import Foundation

struct Customer: Codable, Identifiable {
    var id: String // Unique identifier
    var name: String // Customer name
    var email: String // Customer email
    var phone: String // Customer phone number
    var address: Address // Customer address (nested struct for better organization)

    // Mocked data for testing
    static var mockedCustomers: [Customer] {
        return [
            Customer(
                id: "1",
                name: "John Doe",
                email: "john.doe@example.com",
                phone: "123-456-7890",
                address: Address(
                    street: "123 Main St",
                    city: "Miami",
                    state: "Florida",
                    zipCode: "33101"
                )
            )
        ]
    }
}

// Nested Address struct for better organization
struct Address: Codable {
    var street: String // Street address
    var city: String // City
    var state: String // State
    var zipCode: String // ZIP Code
}
