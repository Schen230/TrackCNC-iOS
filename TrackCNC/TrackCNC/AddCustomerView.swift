//
//  AddCustomerView.swift
//  TrackCNC
//
//  Created by Sunny Chen on 12/8/24.
//

import SwiftUI

struct AddCustomerView: View {
    @State var customerManager: CustomerManager
    @Environment(\.dismiss) var dismiss // To dismiss the view
    
    @State private var name = ""
    @State private var email = ""
    @State private var phone = ""
    @State private var street = ""
    @State private var city = ""
    @State private var state = ""
    @State private var zipCode = ""
    
    // List of U.S. states for the dropdown
    private let states = [
        "Alabama", "Alaska", "Arizona", "Arkansas", "California", "Colorado", "Connecticut", "Delaware",
        "Florida", "Georgia", "Hawaii", "Idaho", "Illinois", "Indiana", "Iowa", "Kansas", "Kentucky",
        "Louisiana", "Maine", "Maryland", "Massachusetts", "Michigan", "Minnesota", "Mississippi",
        "Missouri", "Montana", "Nebraska", "Nevada", "New Hampshire", "New Jersey", "New Mexico",
        "New York", "North Carolina", "North Dakota", "Ohio", "Oklahoma", "Oregon", "Pennsylvania",
        "Rhode Island", "South Carolina", "South Dakota", "Tennessee", "Texas", "Utah", "Vermont",
        "Virginia", "Washington", "West Virginia", "Wisconsin", "Wyoming"
    ]
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Customer Details")) {
                    TextField("Name", text: $name)
                    TextField("Email", text: $email)
                        .keyboardType(.emailAddress)
                    TextField("Phone", text: $phone)
                        .keyboardType(.phonePad)
                }
                
                Section(header: Text("Address")) {
                    TextField("Street", text: $street)
                    TextField("City", text: $city)
                    Picker("State", selection: $state) {
                        ForEach(states, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                    TextField("ZIP Code", text: $zipCode)
                        .keyboardType(.numberPad)
                }
            }
            
            .navigationTitle("Add Customer")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveCustomer()
                        dismiss() // Dismiss the view after saving
                    }
                    .disabled(name.isEmpty || email.isEmpty || phone.isEmpty) // Disable if fields are empty
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss() // Cancel and dismiss
                    }
                }
            }
        }
    }
    
    private func saveCustomer() {
        let address = Address(
            street: street,
            city: city,
            state: state,
            zipCode: zipCode
        )
        customerManager.saveCustomer(name: name, email: email, phone: phone, address: address)
    }

}

#Preview {
    AddCustomerView(customerManager: CustomerManager(isMocked: true))
}
