//
//  CustomerManager.swift
//  TrackCNC
//
//  Created by Sunny Chen on 12/2/24.
//


import Foundation
import FirebaseFirestore

@Observable
class CustomerManager {
    var customers: [Customer] = [] // Replace messages with customer data
    
    private let dataBase = Firestore.firestore() // Instance of Firestore for interacting with the database

    init(isMocked: Bool = false) {
        if isMocked {
            customers = Customer.mockedCustomers // Replace with mocked customer data
        } else {
            // Fetch customer data from Firestore database
            getCustomers()
        }
    }

    // Fetch customer data
    func getCustomers() {
        // Access the "customers" collection in Firestore and listen for changes
        dataBase.collection("customers").addSnapshotListener { querySnapshot, error in
            // Get the documents for the customers collection
            guard let documents = querySnapshot?.documents else {
                print("Error fetching customer documents: \(String(describing: error))")
                return
            }
            
            // Map Firestore documents to Customer objects
            let customers = documents.compactMap { document in
                do {
                    // Decode customer document to your Customer data model
                    return try document.data(as: Customer.self)
                } catch {
                    print("Error decoding document into customer: \(error)")
                    return nil
                }
            }
            
            // Update the customers property with the fetched data
            self.customers = customers.sorted(by: { $0.name < $1.name }) // Sort by customer name
        }
    }

    func saveCustomer(name: String, email: String, phone: String, address: Address) {
        do {
            let customer = Customer(id: UUID().uuidString, name: name, email: email, phone: phone, address: address)
            try dataBase.collection("customers").document(customer.id).setData(from: customer)
        } catch {
            print("Error saving customer to Firestore: \(error)")
        }
    }
    
    func deleteCustomer(_ customer: Customer) {
        let customerID = customer.id 
        
        dataBase.collection("customers").document(customerID).delete { error in
            if let error = error {
                print("Error deleting customer: \(error)")
            } else {
                print("Customer deleted successfully")
                DispatchQueue.main.async {
                    self.customers.removeAll { $0.id == customer.id } // Remove from local array
                }
            }
        }
    }

}
