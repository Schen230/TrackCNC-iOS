//
//  ContentView.swift
//  TrackCNC
//
//  Created by Sunny Chen on 12/2/24.
//

import SwiftUI

enum Tab {
    case customers
    case chat
}

struct ContentView: View {
    @State var customerManager: CustomerManager
    @State private var isShowingAddCustomerView = false
    @State private var selectedTab: Tab = .customers // State variable for the active tab

    init(isMocked: Bool = false) {
        customerManager = CustomerManager(isMocked: isMocked)
    }

    @Environment(AuthManager.self) var authManager // Access authManager from the environment

    var body: some View {
        TabView(selection: $selectedTab) {
            // Customers Tab
            NavigationStack {
                ZStack {
                    // Customer List
                    CustomerListView(customerManager: customerManager)

                    // Floating Add Button
                    VStack {
                        Spacer()
                        HStack {
                            Spacer()
                            Button(action: {
                                isShowingAddCustomerView = true // Show Add Customer View
                            }) {
                                Image(systemName: "plus.circle.fill")
                                    .resizable()
                                    .frame(width: 60, height: 60)
                                    .foregroundColor(.blue)
                                    .shadow(radius: 4)
                                    .padding()
                            }
                        }
                    }
                }
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    // Customers Title
                    ToolbarItem(placement: .principal) {
                        Text("Customers")
                            .font(.headline)
                    }
                    // Sign out button
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button("Sign out") {
                            authManager.signOut() // Sign out the user
                        }
                    }
                }
                .sheet(isPresented: $isShowingAddCustomerView) {
                    AddCustomerView(customerManager: customerManager)
                }
            }
            .tabItem {
                Label("Customers", systemImage: "person.3.fill") // Tab icon and label
            }
            .tag(Tab.customers)

            // Chat Tab
            NavigationStack {
                ChatView(selectedTab: $selectedTab)
            }
            .tabItem {
                Label("Shop Chat", systemImage: "message.fill") // Tab icon and label
            }
            .tag(Tab.chat)
        }
        .accentColor(.blue) // Set the color for selected tab
    }
}

// Example CustomerRow to display customer details
struct CustomerRow: View {
    let customer: Customer

    var body: some View {
        VStack(alignment: .leading) {
            Text(customer.name)
                .font(.headline)
            Text(customer.email)
                .font(.subheadline)
                .foregroundColor(.gray)
            Text(customer.phone)
                .font(.subheadline)
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(10)
    }
}

#Preview {
    ContentView(isMocked: true) // Use the mocked version of the customer manager in the preview
        .environment(AuthManager(isMocked: true))
}
