//
//  PlaceHolderScreen.swift
//  SeniorProjectI
//
//  Created by c on 27/12/2569 BE.
//

import SwiftUI

struct PlaceholderScreen<Content: View>: View {
    let title: String
    let note: String
    @ViewBuilder var content: Content

    var body: some View {
        List {
            Section { Text(note).foregroundStyle(Theme.Colors.brownSecondary) }
            content
        }
        .navigationTitle(title)
    }
}

extension PlaceholderScreen where Content == EmptyView {
    init(title: String, note: String) {
        self.init(title: title, note: note) { EmptyView() }
    }
}
