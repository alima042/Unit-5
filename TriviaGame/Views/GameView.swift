//
//  GameView.swift
//  TriviaGame
//
//  Created by Alfredo Lima.
//

import SwiftUI
import Combine

struct GameView: View {
    let amount: Int
    let category: TriviaCategory
    let difficulty: TriviaDifficulty
    let type: TriviaQuestionType
    
    @State private var questions: [TriviaQuestion] = []
    @State private var isLoading = true
    @State private var errorMessage: String? = nil
    
    @State private var currentQuestionIndex = 0
    @State private var selectedAnswer: String? = nil
    @State private var score = 0
    @State private var isGameFinished = false
    
    // Auto-Timer
    @State private var timeRemaining = 15
    @State private var isTimerRunning = false
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        VStack {
            if isLoading {
                ProgressView("Fetching questions...")
            } else if let errorMessage = errorMessage {
                Text("Error: \(errorMessage)")
                    .foregroundColor(.red)
                    .padding()
                Button("Retry") {
                    fetchQuestions()
                }
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(8)
            } else if questions.isEmpty {
                Text("No questions found for the selected options.")
            } else if isGameFinished {
                finishView
            } else {
                gameplayView
            }
        }
        .navigationTitle("Question \(currentQuestionIndex + 1)/\(questions.isEmpty ? amount : questions.count)")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            fetchQuestions()
        }
        .onDisappear {
            isTimerRunning = false
        }
        .onReceive(timer) { _ in
            if isTimerRunning && !isGameFinished {
                if timeRemaining > 0 {
                    timeRemaining -= 1
                } else {
                    isTimerRunning = false
                    autoSubmit()
                }
            }
        }
    }
    
    var finishView: some View {
        VStack(spacing: 20) {
            Text("Game Over!")
                .font(.largeTitle)
                .bold()
            
            Text("Your Score: \(score)/\(questions.count)")
                .font(.title2)
            
            if score == questions.count && questions.count > 0 {
                Text("Perfect!")
                    .foregroundColor(.green)
                    .bold()
            }
        }
        .padding()
    }
    
    var gameplayView: some View {
        VStack(alignment: .leading, spacing: 20) {
            let currentQuestion = questions[currentQuestionIndex]
            
            HStack {
                Spacer()
                Text("Time: \(timeRemaining)")
                    .font(.headline)
                    .foregroundColor(timeRemaining <= 5 ? .red : .primary)
            }
            .padding(.horizontal)
            
            Text(currentQuestion.question.htmlDecoded)
                .font(.title2)
                .fontWeight(.semibold)
                .padding()
            
            ForEach(currentQuestion.allAnswers, id: \.self) { answer in
                Button(action: {
                    selectAnswer(answer)
                }) {
                    HStack {
                        Text(answer.htmlDecoded)
                            .foregroundColor(.primary)
                            .multilineTextAlignment(.leading)
                        Spacer()
                        if selectedAnswer == answer {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.blue)
                        } else {
                            Image(systemName: "circle")
                                .foregroundColor(.gray)
                        }
                    }
                    .padding()
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(selectedAnswer == answer ? Color.blue : Color.gray, lineWidth: 2)
                    )
                }
                .padding(.horizontal)
            }
            
            Spacer()
            
            Button(action: {
                submitAnswer()
            }) {
                Text("Submit Answer")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .foregroundColor(.white)
                    .background(selectedAnswer == nil ? Color.gray : Color.blue)
                    .cornerRadius(10)
            }
            .disabled(selectedAnswer == nil)
            .padding()
        }
    }
    
    private func fetchQuestions() {
        isLoading = true
        errorMessage = nil
        isGameFinished = false
        score = 0
        currentQuestionIndex = 0
        
        Task {
            do {
                let fetchedQuestions = try await TriviaClient.shared.fetchTriviaQuestions(
                    amount: amount,
                    category: category,
                    difficulty: difficulty,
                    type: type
                )
                DispatchQueue.main.async {
                    self.questions = fetchedQuestions
                    self.isLoading = false
                    if !fetchedQuestions.isEmpty {
                        self.startTimer()
                    }
                }
            } catch {
                DispatchQueue.main.async {
                    self.errorMessage = error.localizedDescription
                    self.isLoading = false
                }
            }
        }
    }
    
    private func startTimer() {
        timeRemaining = 15
        isTimerRunning = true
    }
    
    private func selectAnswer(_ answer: String) {
        selectedAnswer = answer
    }
    
    private func submitAnswer() {
        let currentQuestion = questions[currentQuestionIndex]
        if selectedAnswer == currentQuestion.correctAnswer {
            score += 1
        }
        
        moveToNextQuestion()
    }
    
    private func autoSubmit() {
        if let selected = selectedAnswer {
            let currentQuestion = questions[currentQuestionIndex]
            if selected == currentQuestion.correctAnswer {
                score += 1
            }
        }
        moveToNextQuestion()
    }
    
    private func moveToNextQuestion() {
        isTimerRunning = false
        selectedAnswer = nil
        
        if currentQuestionIndex < questions.count - 1 {
            currentQuestionIndex += 1
            startTimer()
        } else {
            isGameFinished = true
        }
    }
}
