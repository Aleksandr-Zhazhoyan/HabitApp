//
//  AddHabitView.swift
//  Habit
//
//  Created by Aleksandr Zhazhoyan on 31.07.2025.
//

import SwiftUI

struct AddHabitView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var habits: Habits
    
    @State private var title = ""
    @State private var description = ""
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Habit Name", text: $title)
                TextField("Description", text: $description)
            }
            .navigationTitle("New Habit")
            .navigationBarBackButtonHidden(true)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        let habit = Habit(title: title, description: description)
                        habits.items.append(habit)
                        dismiss()
                    }
                    .disabled(title.isEmpty)
                }
            }
        }
    }
}
