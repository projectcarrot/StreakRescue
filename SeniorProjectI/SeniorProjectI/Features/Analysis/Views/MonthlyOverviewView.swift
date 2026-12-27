//
//  MonthlyAnalysis.swift
//  SeniorProjectI
//
//  Created by c on 27/12/2569 BE.
//

import SwiftUI

struct MonthlyOverviewView: View {
    var body: some View {
        PlaceholderScreen(title: "Your 4 weeks", note: "Overview (F8)") {
            NavigationLink("Habit connections") { PlaceholderScreen(title: "Habit connections", note: "Cross-habit analysis") }
            NavigationLink("Habit results") { PlaceholderScreen(title: "Habit results", note: "Per-habit results") }
            NavigationLink("Prediction") { PlaceholderScreen(title: "Prediction", note: "ML result") }
            NavigationLink("Your plan") { PlanView() }
        }
    }
}

struct PlanView: View {
    var body: some View {
        PlaceholderScreen(title: "Your plan", note: "Accept / edit / reject (F9)") {
            NavigationLink("Accept plan") { PlaceholderScreen(title: "Plan accepted", note: "Next 4 weeks start today") }
        }
    }
}
