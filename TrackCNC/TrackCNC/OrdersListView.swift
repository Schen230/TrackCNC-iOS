//
//  OrdersListView.swift
//  TrackCNC
//
//  Created by Sunny Chen on 12/8/24.
//

import SwiftUI
import FirebaseFirestore

struct OrdersListView: View {
    let customer: Customer
    @State private var orders: [Order] = []
    @State private var listenerHandle: ListenerRegistration?
    
    var body: some View {
        NavigationStack {
            if orders.isEmpty {
                Text("No orders found")
                    .foregroundColor(.gray)
                    .padding()
            } else {
                List(orders) { order in
                    NavigationLink(destination: OrderDetailView(
                        order: order,
                        onDeleteOrder: { deletedOrder in
                            orders.removeAll { $0.id == deletedOrder.id } // Remove the deleted order
                        },
                        onCompleteOrder: { completedOrder in
                            if let index = orders.firstIndex(where: { $0.id == completedOrder.id }) {
                                orders[index].isCompleted = true // Update the order's completion status
                            }
                        }
                    )) {
                        VStack(alignment: .leading) {
                            Text(order.description)
                                .font(.headline)
                            Text("Delivery Date: \(order.deliveryDate.formatted(date: .abbreviated, time: .omitted))")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                        .foregroundColor(order.isCompleted ? .gray : .primary) // Gray out completed orders
                    }
                }
            }
        }
        .onAppear {
            startListeningForOrders()
        }
        .onDisappear {
            stopListeningForOrders()
        }
}

    private func startListeningForOrders() {
        let database = Firestore.firestore()
        listenerHandle = database.collection("orders")
            .whereField("customerID", isEqualTo: customer.id)
            .addSnapshotListener { snapshot, error in
                if let error = error {
                    print("Error listening for orders: \(error)")
                } else {
                    orders = snapshot?.documents.compactMap { document in
                        try? document.data(as: Order.self)
                    } ?? []
                }
            }
    }

    private func stopListeningForOrders() {
        listenerHandle?.remove() // Remove the Firestore listener when the view disappears
    }
}
