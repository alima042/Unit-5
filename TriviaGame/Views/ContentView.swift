//
//  ContentView.swift
//  TriviaGame
//
//  Created by Alfredo Lima.
//

import SwiftUI

struct ContentView: View {
    
    @State private var numberOfQuestions: Double = 10
    @State private var category: TriviaCategory = .any
    @State private var difficulty: TriviaDifficulty = .any
    @State private var type: TriviaQuestionType = .any
    
    @State private var isGameActive = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Options")) {
                    VStack(alignment: .leading) {
                        Text("Number of Questions: \(Int(numberOfQuestions))")
                        Slider(value: $numberOfQuestions, in: 5...50, step: 1)
                    }
                    
                    Picker("Category", selection: $category) {
                        ForEach(TriviaCategory.allCases) { category in
                            Text(category.displayName).tag(category)
                        }
                    }
                    
                    Picker("Difficulty", selection: $difficulty) {
                        ForEach(TriviaDifficulty.allCases) { difficulty in
                            Text(difficulty.displayName).tag(difficulty)
                        }
                    }
                    
                    Picker("Type", selection: $type) {
                        ForEach(TriviaQuestionType.allCases) { type in
                            Text(type.displayName).tag(type)
                        }
                    }
                }
                
                Section {
                    Button(action: {
                        isGameActive = true
                    }) {
                        Text("Start Game")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .foregroundColor(.white)
                            .background(Color.blue)
                            .cornerRadius(10)
                    }
                    .padding(.vertical, 8)
                }
            }
            .navigationTitle("Trivia Game")
            .navigationDestination(isPresented: $isGameActive) {
                GameView(
                    amount: Int(numberOfQuestions),
                    category: category,
                    difficulty: difficulty,
                    type: type
                )
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
