//
//  Goal.swift
//  GoalPost
//
//  Created by Joshua Browning on 12/3/25.
//

import SwiftUI
import Foundation

var TotalGoals: Int = 0

struct Goal: Identifiable, Hashable {
    let id = UUID()
    
    var name: String
    var perDay: Int             // # of times per day
    var days: [String]          // Days to complete
    var minutes: Double         // Time to complete
    var reminders: Int          // # of reminders
    var shared: Bool            // Shared goal or individual
    var completed: Bool = false // True if goal is completed
    
    init(name: String, perDay: Int, days: [String], minutes: Double, reminders: Int, shared: Bool, completed: Bool = false) {
        self.name = name
        self.perDay = perDay
        self.days = days
        self.minutes = minutes
        self.reminders = reminders
        self.shared = shared
        self.completed = completed
    }
        
}


