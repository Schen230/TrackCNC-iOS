//
//  OrderNotesView.swift
//  TrackCNC
//
//  Created by Sunny Chen on 12/8/24.
//


import SwiftUI
import FirebaseAuth
import FirebaseFirestore

struct OrderNotesView: View {
    let order: Order
    @State private var comments: [Comment] = [] // List of comments
    @State private var newComment = "" // New comment text
    private let database = Firestore.firestore()

    var body: some View {
        VStack {
            // Display Comments
            ScrollView {
                ForEach(comments) { comment in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(comment.author)
                            .font(.caption)
                            .foregroundColor(.gray)
                        
                        Text(comment.text)
                            .font(.body)
                        
                        Text(comment.timestamp.formatted(date: .abbreviated, time: .shortened))
                            .font(.caption2)
                            .foregroundColor(.gray)
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(8)
                    .padding(.horizontal)
                }
            }

            // Comment Input Area
            HStack(alignment: .center) {
                TextField("Message", text: $newComment, axis: .vertical) // Multi-line text field
                    .padding(.leading)
                    .padding(.trailing, 4)
                    .padding(.vertical, 8)
                    .background(Color(.systemGray6))
                    .cornerRadius(20)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                    )

                // Send Comment Button
                Button {
                    addComment()
                } label: {
                    Image(systemName: "arrow.up.circle.fill") // Arrow icon
                        .resizable()
                        .frame(width: 30, height: 30)
                        .foregroundColor(.blue)
                        .padding(4)
                }
                .disabled(newComment.isEmpty) // Disable if input is empty
            }
            .padding()
        }
        .navigationTitle("Order Notes")
        .onAppear {
            fetchComments()
        }
    }

    // Fetch Comments from Firestore
    private func fetchComments() {
        database.collection("orders")
            .document(order.id ?? "")
            .collection("comments")
            .order(by: "timestamp", descending: false) // Fetch in ascending order by timestamp
            .addSnapshotListener { snapshot, error in
                if let error = error {
                    print("Error fetching comments: \(error)")
                } else {
                    comments = snapshot?.documents.compactMap { document in
                        try? document.data(as: Comment.self)
                    } ?? []
                }
            }
    }

    // Add New Comment to Firestore
    private func addComment() {
        guard let orderID = order.id else { return }
        
        // Get the current user's email
        let userEmail = Auth.auth().currentUser?.email ?? "Unknown User"

        let comment = Comment(
            id: UUID().uuidString,
            text: newComment,
            author: userEmail, // Set the author's name to the user's email
            timestamp: Date()
        )

        do {
            try database.collection("orders")
                .document(orderID)
                .collection("comments")
                .document(comment.id ?? UUID().uuidString)
                .setData(from: comment)

            newComment = "" // Clear input field
        } catch {
            print("Error adding comment: \(error)")
        }
    }

}

struct Comment: Identifiable, Codable {
    var id: String?
    var text: String
    var author: String
    var timestamp: Date
}

#Preview {
    OrderNotesView(order: Order(
        id: "1",
        description: "Custom aluminum parts",
        customerID: "12345",
        totalPrice: 250.0,
        totalParts: 5,
        materialType: "Aluminum",
        deliveryDate: Date()
    ))
}

