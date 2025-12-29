//
//  ContentView.swift
//  GoalPost
//
//  Created by Joshua Browning on 12/25/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var goalList = GoalList()
    @State private var showEditAlert = false
    @State private var selectedGoal: Goal? = nil
    @State private var createGoal = false
    @State private var longPressHaptic = false
    
    var body: some View {
        NavigationStack {
            List(goalList.goals) { goalEntry in
                NavigationLink(value: goalEntry) {
                    GoalListEntryItem(goal: goalEntry)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .contentShape(Rectangle())
                        .onLongPressGesture(minimumDuration: 0.5) {
                            selectedGoal = goalEntry
                            showEditAlert = true
                            longPressHaptic.toggle()
                        }
                }
                .sensoryFeedback(.selection, trigger: longPressHaptic)
            }
            .alert("\(selectedGoal?.name ?? "Selected Goal")", isPresented: $showEditAlert, actions: {
                Button("Edit", role: .confirm) {
                    if let goal = selectedGoal {
                        // TODO: Implement completion handling for goal
                        print("Completed goal: \(goal.name)")
                    }
                    selectedGoal = nil
                }
                Button("Delete", role: .destructive) {
                    if let goal = selectedGoal {
                        // TODO: Implement completion handling for goal
                        goalList.removeGoal(goal: goal)
                        print("Deleted goal: \(goal.name)")
                    }
                    selectedGoal = nil
                }
            }, message: {
                Text("What would you like to do?")
            })
            .navigationDestination(for: Goal.self) { goal in
                GoalView(goal: goal)
            }
            .navigationTitle("Goals left to complete: \(goalList.goals.count)")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem {
                    Button {
                        goalList.addGoal()
                        createGoal.toggle()
                    } label: {
                        Image(systemName: "plus.circle.fill")
                    }
                    .sensoryFeedback(.success, trigger: createGoal)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}

