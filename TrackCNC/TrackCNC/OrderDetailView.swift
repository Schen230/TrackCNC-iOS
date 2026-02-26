//
//  OrderDetailView.swift
//  TrackCNC
//
//  Created by Sunny Chen on 12/8/24.
//


import SwiftUI
import FirebaseFirestore

struct OrderDetailView: View {
    let order: Order
    @State private var tasks: [TaskItem] = [] // List of tasks for the order
    @State private var isShowingAddTaskView = false // Toggle for showing the add task view
    @State private var isShowingNotesView = false // Toggle for showing the order notes view
    @State private var isOrderCompleted = false // State for marking the order as completed

    var onDeleteOrder: (Order) -> Void // Callback to remove the order from the list
    var onCompleteOrder: (Order) -> Void // Callback to update the order's completion status

    let database = Firestore.firestore()
    var tasksListener: ListenerRegistration? // Listener for tasks

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Order Description")
                .font(.title)
            Text(order.description)
                .font(.title2)

            Text("Total Price: $\(order.totalPrice, specifier: "%.2f")")
                .font(.body)

            Text("Total Parts: \(order.totalParts)")
                .font(.body)

            Text("Material Type: \(order.materialType)")
                .font(.body)

            Text("Expected Delivery Date: \(order.deliveryDate.formatted(date: .abbreviated, time: .omitted))")
                .font(.body)

            Divider()
            
            // Tasks Section
            Text("Tasks")
                .font(.title2)
                .font(.headline)
            
            List {
                ForEach(tasks) { task in
                    HStack {
                        Button(action: {
                            toggleTaskCompletion(task)
                        }) {
                            Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                                .foregroundColor(task.isCompleted ? .green : .blue)
                        }
                        Text(task.description)
                            .foregroundColor(task.isCompleted ? .gray : .primary)
                            .strikethrough(task.isCompleted)
                    }
                }
            }
            .listStyle(PlainListStyle())

            Spacer()
            
            // Notes Link
            Text("Notes")
                .font(.headline)
                .foregroundColor(.blue)
                .onTapGesture {
                    isShowingNotesView = true // Show the notes view
                }
                .sheet(isPresented: $isShowingNotesView) {
                    OrderNotesView(order: order)
                }
                .padding(.bottom, 16)
            
            // Bottom Buttons
            HStack {
                Button(action: deleteOrder) {
                    Text("Delete Order")
                        .font(.headline)
                        .foregroundColor(.red)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(10)
                        .shadow(radius: 2)
                }

                Button(action: markOrderAsCompleted) {
                    Text(isOrderCompleted ? "Order Completed" : "Completed")
                        .font(.headline)
                        .foregroundColor(isOrderCompleted ? .gray : .green)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(10)
                        .shadow(radius: 2)
                }
            }
            .padding(.horizontal)
        }
        .padding()
        .navigationTitle("Order Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            // Add Task Button
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    isShowingAddTaskView = true
                }) {
                    Image(systemName: "plus.circle")
                        .font(.title2)
                }
            }
        }
        .sheet(isPresented: $isShowingAddTaskView) {
            AddTaskView { newTask in
                saveTask(newTask)
            }
        }
        .onAppear {
            startListeningForTasks()
        }
        .onDisappear {
            stopListeningForTasks()
        }
    }

    // Start listening for real-time updates to tasks
    private func startListeningForTasks() {
        database.collection("orders")
            .document(order.id ?? "")
            .collection("tasks")
            .addSnapshotListener { snapshot, error in
                if let error = error {
                    print("Error fetching tasks: \(error)")
                } else {
                    tasks = snapshot?.documents.compactMap { document in
                        try? document.data(as: TaskItem.self)
                    } ?? []
                }
            }
    }


    // Stop listening for real-time updates
    private func stopListeningForTasks() {
        tasksListener?.remove()
    }

    // Toggle Task Completion
    private func toggleTaskCompletion(_ task: TaskItem) {
        guard let index = tasks.firstIndex(where: { $0.id == task.id }) else { return }
        tasks[index].isCompleted.toggle()

        // Update task in Firestore
        database.collection("orders")
            .document(order.id ?? "")
            .collection("tasks")
            .document(task.id)
            .updateData(["isCompleted": tasks[index].isCompleted]) { error in
                if let error = error {
                    print("Error updating task completion: \(error)")
                }
            }
    }

    // Save Task to Firestore
    private func saveTask(_ task: TaskItem) {
        do {
            try database.collection("orders")
                .document(order.id ?? "")
                .collection("tasks")
                .document(task.id)
                .setData(from: task)
        } catch {
            print("Error saving task: \(error)")
        }
    }

    // Delete the order
    private func deleteOrder() {
        database.collection("orders").document(order.id ?? "").delete { error in
            if let error = error {
                print("Error deleting order: \(error)")
            } else {
                print("Order deleted successfully!")
                onDeleteOrder(order) // Notify parent view to remove the order
            }
        }
    }

    // Mark order as completed
    private func markOrderAsCompleted() {
        guard let orderID = order.id else {
            print("Order ID is nil")
            return
        }

        database.collection("orders").document(orderID).updateData(["isCompleted": true]) { error in
            if let error = error {
                print("Error marking order as completed: \(error)")
            } else {
                isOrderCompleted = true
                print("Order marked as completed successfully!")
            }
        }
    }
}

struct TaskItem: Identifiable, Codable {
    let id: String
    let description: String
    var isCompleted: Bool = false
}

#Preview {
    OrderDetailView(
        order: Order(
            id: "1",
            description: "Custom aluminum parts",
            customerID: "12345",
            totalPrice: 250.0,
            totalParts: 5,
            materialType: "Aluminum",
            deliveryDate: Date()
        ),
        onDeleteOrder: { deletedOrder in
            print("Mock: Order deleted -> \(deletedOrder.id ?? "unknown ID")")
        },
        onCompleteOrder: { completedOrder in
            print("Mock: Order marked as completed -> \(completedOrder.id ?? "unknown ID")")
        }
    )
}

