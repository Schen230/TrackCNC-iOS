//
//  CustomerDetailView.swift
//  TrackCNC
//
//  Created by Sunny Chen on 12/8/24.
//

import SwiftUI

struct CustomerDetailView: View {
    let customer: Customer
    @State var customerManager: CustomerManager
    @State private var isShowingAddOrderView = false
    @State private var isShowingOrdersListView = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Name: \(customer.name)")
                .font(.title2)
            Text("Email: \(customer.email)")
                .font(.body)
                .foregroundColor(.gray)
            Text("Phone: \(customer.phone)")
                .font(.body)
                .foregroundColor(.gray)
            
            // Display the customer address
              VStack(alignment: .leading, spacing: 4) {
                  Text("Address:")
                      .font(.headline)
                  Text("\(customer.address.street)")
                  Text("\(customer.address.city), \(customer.address.state) \(customer.address.zipCode)")
              }
              .font(.body)
              .foregroundColor(.gray)
            
            Divider()
            
            // Orders Section
            Text("Orders")
                .font(.headline)
                .padding(.top)
            
            OrdersListView(customer: customer)
            
            Spacer()
            
            // Delete Customer button at the bottom
            Button(action: {
                deleteCustomer()
            }) {
                Text("Delete Customer")
                    .font(.headline)
                    .foregroundColor(.red)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(10)
                    .shadow(radius: 2)
            }
        }
        .padding()
        .navigationTitle("Customer Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            // Add Order button
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    isShowingAddOrderView = true // Show Add Order View
                }) {
                    Image(systemName: "plus") // Plus icon for adding orders
                        .font(.title2)
                }
            }
        }
        .sheet(isPresented: $isShowingAddOrderView) {
            AddOrderView(customer: customer) // Pass the customer to AddOrderView
        }
    }
    
    private func deleteCustomer() {
        customerManager.deleteCustomer(customer) // Call delete function
    }
}

#Preview {
    CustomerDetailView(
        customer: Customer(
            id: "1",
            name: "John Doe",
            email: "john.doe@example.com",
            phone: "123-456-7890",
            address: Address(
                street: "123 Main St",
                city: "Naples",
                state: "FL",
                zipCode: "34102"
            )
        ),
        customerManager: CustomerManager(isMocked: true)
    )
}
