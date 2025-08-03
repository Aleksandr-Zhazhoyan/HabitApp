//
//  HabitDetailView.swift
//  Habit
//
//  Created by Aleksandr Zhazhoyan on 31.07.2025.
//

import SwiftUI

struct HabitDetailView: View {
    let habit: Habit
    @ObservedObject var habits: Habits
    
    var body: some View {
        VStack(spacing: 20) {
            Text(habit.description)
                .font(.body)
                .padding()
            
            Text("You've done this \(habit.count) times")
                .font(.title2)
            
            Button {
                habits.update(habit, increment: true)
            } label: {
                Text("+1")
                    .font(.title)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(.purple)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .padding()
        }
        .navigationTitle(habit.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
