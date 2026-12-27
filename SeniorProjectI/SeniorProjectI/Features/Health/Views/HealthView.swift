//
//  HealthView.swift
//  SeniorProjectI
//
//  Created by c on 27/12/2569 BE.
//

import SwiftUI

struct HealthView: View {
    var body: some View {
        PlaceholderScreen(title: "Health", note: "Synced from Apple Health (F3)") {
            NavigationLink("Sleep") { PlaceholderScreen(title: "Sleep", note: "Time asleep") }
            NavigationLink("Walking") { PlaceholderScreen(title: "Walking", note: "Daily steps") }
            NavigationLink("Exercise") { PlaceholderScreen(title: "Exercise", note: "Workouts") }
        }
    }
}
