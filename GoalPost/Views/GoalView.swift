//
//  GoalView.swift
//  GoalPost
//
//  Created by Joshua Browning on 12/24/25.
//

import SwiftUI

struct GoalView: View {
    let goal: Goal
    
    private var title: String {
        "Edit goal"
    }
    
    var body: some View {
        ScrollView {
            Text(goal.name)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .navigationTitle(title)
    }
}
