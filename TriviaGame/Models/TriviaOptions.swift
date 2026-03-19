//
//  TriviaOptions.swift
//  TriviaGame
//
//  Created by Alfredo Lima.
//

import Foundation

enum TriviaCategory: Int, CaseIterable, Identifiable {
    case any = 0
    case generalKnowledge = 9
    case books = 10
    case film = 11
    case music = 12
    case videoGames = 15
    case scienceComputers = 18
    case sports = 21
    case animals = 27
    
    var id: Int { self.rawValue }
    
    var displayName: String {
        switch self {
        case .any: return "Any Category"
        case .generalKnowledge: return "General Knowledge"
        case .books: return "Books"
        case .film: return "Film"
        case .music: return "Music"
        case .videoGames: return "Video Games"
        case .scienceComputers: return "Science & Computers"
        case .sports: return "Sports"
        case .animals: return "Animals"
        }
    }
}

enum TriviaDifficulty: String, CaseIterable, Identifiable {
    case any = ""
    case easy = "easy"
    case medium = "medium"
    case hard = "hard"
    
    var id: String { self.rawValue }
    
    var displayName: String {
        switch self {
        case .any: return "Any Difficulty"
        case .easy: return "Easy"
        case .medium: return "Medium"
        case .hard: return "Hard"
        }
    }
}

enum TriviaQuestionType: String, CaseIterable, Identifiable {
    case any = ""
    case multipleChoice = "multiple"
    case trueFalse = "boolean"
    
    var id: String { self.rawValue }
    
    var displayName: String {
        switch self {
        case .any: return "Any Type"
        case .multipleChoice: return "Multiple Choice"
        case .trueFalse: return "True / False"
        }
    }
}
