//
//  MainTabView.swift
//  SeniorProjectI
//
//  Created by c on 27/12/2569 BE.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            Tab("Today", systemImage: "sun.max") { NavigationStack { TodayView() } }
            Tab("Track", systemImage: "timer") { NavigationStack { TrackView() } }
            Tab("Health", systemImage: "heart") { NavigationStack { HealthView() } }
            Tab("Weekly", systemImage: "chart.bar") { NavigationStack { WeeklySummaryView() } }
            Tab("Profile", systemImage: "person") { NavigationStack { ProfileView() } }
        }
//        .tint(Theme.accent)
    }
}

#Preview { MainTabView() }
