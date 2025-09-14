//
//  NoteModel.swift
//  Notes
//
//  Created by Robert Nikolas Torres on 9/10/25.
//
import SwiftUI
import Foundation

public struct Note: Identifiable {
    public let id: UUID
    var title: String;
    var content: String;
    var timeStamp: Date;
//    var tag: String;
//    var isFavorite: Bool = false;
}
