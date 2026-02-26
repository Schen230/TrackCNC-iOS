//
//  AddTaskView.swift
//  TrackCNC
//
//  Created by Sunny Chen on 12/8/24.
//


import SwiftUI

struct AddTaskView: View {
    @Environment(\.dismiss) var dismiss
    @State private var taskDescription = ""
    var onAddTask: (TaskItem) -> Void

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Task Description")) {
                    TextField("Enter task description", text: $taskDescription)
                }
            }
            .navigationTitle("Add Task")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        if !taskDescription.isEmpty {
                            let newTask = TaskItem(id: UUID().uuidString, description: taskDescription, isCompleted: false)
                            onAddTask(newTask)
                            dismiss()
                        }
                    }
                    .disabled(taskDescription.isEmpty) // Disable the button if the description is empty
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
}
