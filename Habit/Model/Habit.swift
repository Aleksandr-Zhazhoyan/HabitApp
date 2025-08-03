//
//  Habit.swift
//  Habit
//
//  Created by Aleksandr Zhazhoyan on 31.07.2025.
//

import Foundation

struct Habit: Identifiable, Codable, Hashable {
    var id = UUID()
    var title: String
    var description: String
    var count: Int = 0
}
