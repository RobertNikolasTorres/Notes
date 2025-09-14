//
//  EditItemView.swift
//  Notes
//
//  Created by Robert Nikolas Torres on 9/10/25.
//

import SwiftUI
import CoreData

struct addEditView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss
    
    @ObservedObject var item : Item
    @State private var title: String = ""
    @State private var content: String = ""
    @State private var text : String = ""
    
    var body: some View {
        Form {
            Section("Note") {
                TextField("Edit text...", text: $text, axis: .vertical)
                    .lineLimit(8, reservesSpace: true)
            }
            Section {
                Button(role: .destructive) {
                    deleteItem()
                } label: {
                    Label("Delete Note", systemImage: "trash")
                }
            }
        }
        .navigationTitle("Edit Note")
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") { save() }
                    .disabled(text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
        }
        .onAppear {
            text = item.text ?? ""
        }
    }

    private func save() {
        item.text = text
        if item.timestamp == nil { item.timestamp = Date() }
        do {
            try viewContext.save()
            dismiss()
        } catch{
            print("Save error", error.localizedDescription)
        }
    }
    
    private func deleteItem() {
        viewContext.delete(item)
        do {
            try viewContext.save()
            dismiss()
        } catch {
            print("Delete error:", error.localizedDescription)
        }
    }
}
