//
//  TriviaClient.swift
//  TriviaGame
//
//  Created by Alfredo Lima.
//

import Foundation

class TriviaClient {
    static let shared = TriviaClient()
    
    func fetchTriviaQuestions(amount: Int, category: TriviaCategory, difficulty: TriviaDifficulty, type: TriviaQuestionType) async throws -> [TriviaQuestion] {
        var urlComponents = URLComponents(string: "https://opentdb.com/api.php")!
        
        var queryItems: [URLQueryItem] = [
            URLQueryItem(name: "amount", value: "\(amount)")
        ]
        
        if category != .any {
            queryItems.append(URLQueryItem(name: "category", value: "\(category.rawValue)"))
        }
        
        if difficulty != .any {
            queryItems.append(URLQueryItem(name: "difficulty", value: difficulty.rawValue))
        }
        
        if type != .any {
            queryItems.append(URLQueryItem(name: "type", value: type.rawValue))
        }
        
        urlComponents.queryItems = queryItems
        
        guard let url = urlComponents.url else {
            throw URLError(.badURL)
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        let decoder = JSONDecoder()
        let triviaResponse = try decoder.decode(TriviaResponse.self, from: data)
        return triviaResponse.results
    }
}
