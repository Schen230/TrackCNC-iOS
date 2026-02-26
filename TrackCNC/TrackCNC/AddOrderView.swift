//
//  AddOrderView.swift
//  TrackCNC
//
//  Created by Sunny Chen on 12/8/24.
//
import SwiftUI
import FirebaseFirestore
import FirebaseStorage

struct AddOrderView: View {
    let customer: Customer

    @State private var orderDescription = ""
    @State private var totalOrderPrice = ""
    @State private var totalParts = ""
    @State private var materialType = "Aluminum"
    @State private var deliveryDate = Date()
    @State private var selectedImage: UIImage? = nil // For the selected or captured image
    @State private var isShowingImagePicker = false // To toggle image picker

    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationStack {
            VStack {
                Form {
                    // Order Description
                    Section(header: Text("Order Details")) {
                        TextField("Description", text: $orderDescription)
                    }

                    // Total Order Price
                    Section(header: Text("Order Price")) {
                        TextField("Total Price", text: $totalOrderPrice)
                            .keyboardType(.decimalPad)
                    }

                    // Total Parts
                    Section(header: Text("Total Parts")) {
                        TextField("Number of Parts", text: $totalParts)
                            .keyboardType(.numberPad)
                    }

                    // Material Type Picker
                    Section(header: Text("Material Type")) {
                        Picker("Material", selection: $materialType) {
                            Text("Aluminum").tag("Aluminum")
                            Text("Steel").tag("Steel")
                            Text("Stainless Steel").tag("Stainless Steel")
                        }
                        .pickerStyle(MenuPickerStyle())
                    }

                    // Delivery Date Picker
                    Section(header: Text("Expected Delivery Date")) {
                        DatePicker("Select Date", selection: $deliveryDate, displayedComponents: .date)
                    }

                    // Preview Selected Image
                    if let selectedImage = selectedImage {
                        Section(header: Text("Attached Image")) {
                            Image(uiImage: selectedImage)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 200)
                        }
                    }
                }

                Spacer()

                // Buttons for Photo Actions
                HStack {
                    Button(action: {
                        isShowingImagePicker = true
                    }) {
                        HStack {
                            Image(systemName: "photo.on.rectangle")
                            Text("Upload Photo")
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .padding()
                }
            }
            .navigationTitle("Add Order")
            .toolbar {
                // Save Button
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveOrder()
                        dismiss()
                    }
                    .disabled(orderDescription.isEmpty || totalOrderPrice.isEmpty || totalParts.isEmpty)
                }

                // Cancel Button
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .sheet(isPresented: $isShowingImagePicker) {
                ImagePickerView(selectedImage: $selectedImage)
            }
        }
    }

    private func saveOrder() {
        guard let totalPrice = Double(totalOrderPrice), let parts = Int(totalParts) else {
            print("Invalid input for price or parts")
            return
        }

        let order = Order(
            id: UUID().uuidString,
            description: orderDescription,
            customerID: customer.id,
            totalPrice: totalPrice,
            totalParts: parts,
            materialType: materialType,
            deliveryDate: deliveryDate
        )

        do {
            let database = Firestore.firestore()
            guard let orderID = order.id else {
                print("Order ID is nil")
                return
            }

            try database.collection("orders").document(orderID).setData(from: order)
            print("Order saved successfully!")

            if let image = selectedImage {
                uploadImage(image, orderID: orderID)
            }
        } catch {
            print("Error saving order: \(error)")
        }
    }

    private func uploadImage(_ image: UIImage, orderID: String) {
        let storageRef = Storage.storage().reference().child("order_images/\(orderID).jpg")
        if let imageData = image.jpegData(compressionQuality: 0.8) {
            storageRef.putData(imageData, metadata: nil) { metadata, error in
                if let error = error {
                    print("Error uploading image: \(error)")
                } else {
                    print("Image uploaded successfully!")
                }
            }
        }
    }
}

struct ImagePickerView: UIViewControllerRepresentable {
    @Binding var selectedImage: UIImage?

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.delegate = context.coordinator
        picker.sourceType = .photoLibrary
        return picker
    }

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}

    class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        let parent: ImagePickerView

        init(_ parent: ImagePickerView) {
            self.parent = parent
        }

        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            if let image = info[.originalImage] as? UIImage {
                parent.selectedImage = image
            }
            picker.dismiss(animated: true)
        }

        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            picker.dismiss(animated: true)
        }
    }
}

#Preview {
    AddOrderView(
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
        )
    )
}

