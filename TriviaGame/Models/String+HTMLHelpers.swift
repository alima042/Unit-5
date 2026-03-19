//
//  String+HTMLHelpers.swift
//  TriviaGame
//
//  Created by Alfredo Lima.
//

import Foundation

extension String {
    // Basic HTML unescaping to clean up strings from the API (e.g. &quot; &#039;)
    var htmlDecoded: String {
        guard let data = self.data(using: .utf8) else { return self }
        let options: [NSAttributedString.DocumentReadingOptionKey: Any] = [
            .documentType: NSAttributedString.DocumentType.html,
            .characterEncoding: String.Encoding.utf8.rawValue
        ]
        
        // This is safe to run. It might be slightly slow so we could just use simple replaces for offline
        // but NSAttributedString is more robust.
        // Alternative simple approach down below if AttributedString formatting fails in SwiftUI context.
        var decodedString = self
            .replacingOccurrences(of: "&quot;", with: "\"")
            .replacingOccurrences(of: "&#039;", with: "'")
            .replacingOccurrences(of: "&amp;", with: "&")
            .replacingOccurrences(of: "&lt;", with: "<")
            .replacingOccurrences(of: "&gt;", with: ">")
            .replacingOccurrences(of: "&rsquo;", with: "'")
            .replacingOccurrences(of: "&shy;", with: "")
        
        return decodedString
    }
}
