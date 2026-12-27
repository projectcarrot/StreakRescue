//
//  TodayView.swift
//  SeniorProjectI
//
//  Created by c on 27/12/2569 BE.
//

import SwiftUI

struct TodayView: View {
    var body: some View {
        PlaceholderScreen(title: "Today", note: "Daily progress + recommendations (F6)") {
            NavigationLink("Monthly review (temporary entry)") { MonthlyOverviewView() }
        }
    }
}
