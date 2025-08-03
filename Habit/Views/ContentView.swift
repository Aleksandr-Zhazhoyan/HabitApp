//
//  ContentView.swift
//  Habit
//
//  Created by Aleksandr Zhazhoyan on 31.07.2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var habits = Habits()
    @State private var showingAddHabit = false
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(habits.items) { habit in
                    NavigationLink(value: habit) {
                        VStack(alignment: .leading) {
                            Text(habit.title)
                                .font(.headline)
                            Text(("Done \(habit.count) times"))
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .onDelete(perform: deleteItems)
            }
            .navigationTitle("My Habits")
            .toolbar {
                Button("Add", systemImage: "plus") {
                    showingAddHabit = true
                }
            }
            .sheet(isPresented: $showingAddHabit) {
                AddHabitView(habits: habits)
            }
            .navigationDestination(for: Habit.self) { habit in
                HabitDetailView(habit: habit, habits: habits)
            }
        }
    }
    
    func deleteItems(at offsets: IndexSet) {
        habits.items.remove(atOffsets: offsets)
    }
}

#Preview {
    ContentView()
}
