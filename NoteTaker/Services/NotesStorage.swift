//
//  NotesStorage.swift
//  NoteTaker
//
//  Created by CCS038 on 21/02/26.
//

import Foundation

class NotesStorage {
    
    let key = "note_key"
    
    func save(_ notes: [Note]) {
        if let data = try? JSONEncoder().encode(notes) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    
    func load() -> [Note] {
        guard let data = UserDefaults.standard.data(forKey: key),
              let decoded = try? JSONDecoder().decode([Note].self, from: data)
        else {
            return []
        }
        return decoded
    }
}
