//
//  Habits.swift
//  Habit
//
//  Created by Aleksandr Zhazhoyan on 31.07.2025.
//

import Foundation

@MainActor
class Habits: ObservableObject{
    @Published var items: [Habit] = [] {
        didSet {
            save()
        }
    }
    
    let saveKey = "HabitsData"
    
    init() {
        load()
    }
    
    private func save() {
        if let data = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(data, forKey: saveKey)
        }
    }
    
    private func load() {
        if let data = UserDefaults.standard.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode([Habit].self, from: data) {
            items = decoded
        } else {
            items = []
        }
    }
    
    func update(_ habit: Habit, increment: Bool = false) {
        if let index = items.firstIndex(where: { $0.id == habit.id }) {
            if increment {
                items[index].count += 1
            } else {
                items[index] = habit
            }
        }
    }
}
