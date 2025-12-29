//
//  GoalList.swift
//  GoalPost
//
//  Created by Joshua Browning on 12/24/25.
//

import SwiftUI
import Combine

class GoalList: ObservableObject {
    @Published var goals: [Goal] = [
        Goal(
            name: "Work out",
            perDay: 1,
            days: ["Monday", "Wednesday", "Friday"],
            minutes: 60.0,
            reminders: 0,
            shared: false)
    ]
    
    func addGoal() {
        let goal = Goal(
            name: "New Goal",
            perDay: 1,
            days: ["Monday"],
            minutes: 60.0,
            reminders: 0,
            shared: false)
        
        goals.append(goal)
    }
    
    func removeGoal(goal: Goal) {
        if let idx = goals.firstIndex(where: { $0.id == goal.id }) {
            goals.remove(at: idx)
        } else if let idx = goals.firstIndex(of: goal) {
            goals.remove(at: idx)
        }
    }
}
