//
//  CustomerListView.swift
//  TrackCNC
//
//  Created by Sunny Chen on 12/8/24.
//

import SwiftUI

struct CustomerListView: View {
    @State var customerManager: CustomerManager

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 16) {
                ForEach(customerManager.customers) { customer in
                    NavigationLink(destination: CustomerDetailView(customer: customer, customerManager: customerManager)) {
                        CustomerRow(customer: customer)
                    }
                }
                .padding(5)
                .frame(maxWidth: .infinity)
                .background(Color(.secondarySystemBackground))
                .cornerRadius(15)
                .shadow(radius: 2)
                .padding(.horizontal, 16)
            }
        }
    }
}
