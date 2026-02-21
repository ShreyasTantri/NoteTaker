//
//  NotesViewModel.swift
//  NoteTaker
//
//  Created by CCS038 on 20/02/26.
//

import Foundation
@Observable

class NotesViewModel {
    var notes: [Note] = []
    private let storage = NotesStorage()
    
    init() {
        loadNotes()
    }
    
    var filterNotes: [Note] {
        
        return notes
    }
    
    func add(title: String, content: String) {
        let newNote = Note(title: title, content: content)
        notes.insert(newNote, at: 0)
    }
    
    func delete(note: Note) {
        notes.removeAll(where: { $0.id == note.id })
    }
    
    func togglePin(_ note: Note) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes[index].isPinned.toggle()
        }
    }
    
    func saveNotes() {
        storage.save(notes)
    }
    
    func loadNotes() {
        notes = storage.load()
    }
}
