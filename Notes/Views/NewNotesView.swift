//
//  Untitled.swift
//  Notes
//
//  Created by Robert Nikolas Torres on 9/10/25.
//

import SwiftUI

struct NewNotesView: View {
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("New Note")) {
                    TextField("Enter Note Here...", text: .constant(""))
                    Picker("Select Note Type", selection: .constant(0)) {
                        Text("Important").tag(0)
                        Text("").tag(1)
                        Text("Green").tag(2)
                    }
                }
                Button(action: {}) {
                    Text("Save Note")
                }
            }
        }
    }
}
#Preview {
    NewNotesView()
}
