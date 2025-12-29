//
//  GoalListEntryItem.swift
//  GoalPost
//
//  Created by Joshua Browning on 12/24/25.
//

import SwiftUI

struct GoalListEntryItem: View {
    let goal: Goal
            
    var body: some View {
        VStack(alignment: .center) {
            Text("\(goal.name)")
        }

    }
}
