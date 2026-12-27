//
//  ProfileView.swift
//  SeniorProjectI
//
//  Created by c on 27/12/2569 BE.
//

import SwiftUI

struct ProfileView: View {
    var body: some View {
        PlaceholderScreen(title: "Profile", note: "Profile + settings") {
            NavigationLink("Edit goals") { PlaceholderScreen(title: "Edit goals", note: "Change targets (F2)") }
            NavigationLink("Notifications") { PlaceholderScreen(title: "Notifications", note: "Reminders (F6)") }
        }
    }
}
