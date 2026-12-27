//
//  TrackView.swift
//  SeniorProjectI
//
//  Created by c on 27/12/2569 BE.
//

import SwiftUI

struct TrackView: View {
    @State private var showFeedback = false
    var body: some View {
        PlaceholderScreen(title: "Track", note: "Study, reading, language timers (F3)") {
            Button("End session") { showFeedback = true }
        }
        .sheet(isPresented: $showFeedback) { SessionFeedbackView() }
    }
}

struct SessionFeedbackView: View {
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        NavigationStack {
            PlaceholderScreen(title: "How did it go?", note: "Technique + focus rating") {
                Button("Save") { dismiss() }
            }
        }
        .presentationDetents([.medium])
    }
}
