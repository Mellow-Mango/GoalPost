//
//  GoalCreationView.swift
//  GoalPost
//
//  Created by Joshua Browning on 12/28/25.
//

import SwiftUI

struct GoalCreationView: View {
    @State var name: String = ""
    @State var perDay: Int = 0       // # of times per day
    @State var days: [String] = []          // Days to complete
    
    @State var minutes: Double = 0.0         // Time to complete
    @State var reminders: Int = 0          // # of reminders
    @State var shared: Bool = false      // Shared goal or individual
    
    var completed = false   // Shouldn't be true on creation
        
    
    var body: some View {
        VStack {
            TextField("Name of goal", text: $name)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()
            
            Stepper(value: $perDay, in: 1...10) {
                HStack {
                    Text("Times per day: ")
                    Text("\(perDay)")
                }
            }
            .padding()
            
            List(days, id: \.self) { day in
                
            }
        }
    }
}

#Preview {
    GoalCreationView()
}
