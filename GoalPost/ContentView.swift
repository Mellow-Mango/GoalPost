//
//  ContentView.swift
//  GoalPost
//
//  Created by Joshua Browning on 12/1/25.
//

import SwiftUI

var dailyQuote: String = "When one door closes, a window opens"
var quoteAuthor: String = "Conner Propes"
let startColor = Color(.blue)

struct ContentView: View {
    var body: some View {
        VStack(spacing: 8) {
            Spacer()

            Text(dailyQuote)
                .font(.headline)
                .bold()
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Text("- \(quoteAuthor)")
                .italic()
                .multilineTextAlignment(.center)

            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .overlay(alignment: .bottom) {
            Text("Tap anywhere to continue")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .padding()
                .padding(.horizontal)
        }
        .contentShape(Rectangle())
        .onTapGesture {
            // handle tap
        }
    }
}

#Preview {
    ContentView()
}
