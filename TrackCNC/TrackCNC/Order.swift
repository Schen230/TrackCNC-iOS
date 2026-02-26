//
//  Order.swift
//  TrackCNC
//
//  Created by Sunny Chen on 12/8/24.
//

import Foundation
import FirebaseFirestore

struct Order: Identifiable, Codable {
    @DocumentID var id: String?
    var description: String
    var customerID: String
    var totalPrice: Double
    var totalParts: Int
    var materialType: String
    var deliveryDate: Date
    var isCompleted: Bool = false // Add the isCompleted property with a default value
}

