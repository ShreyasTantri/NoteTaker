//
//  Note.swift
//  NoteTaker
//
//  Created by CCS038 on 19/02/26.
//
import Foundation

struct Note: Codable {
    let id: UUID
    var title: String
    var content: String
    var createdAt: Date
    var isPinned: Bool
    
    init(id: UUID = UUID(), title: String, content: String, createdAt: Date = Date(), isPinned: Bool = false) {
        self.id = id
        self.title = title
        self.content = content
        self.createdAt = createdAt
        self.isPinned = isPinned
    }
}
