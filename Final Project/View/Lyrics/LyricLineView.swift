//
//  LyricLineView.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/11/29.

import SwiftUI

//Combine both LyricLineView and Original Lyrics
struct LyricLineView: View {

    // Receive one original lyric line
    let originalText: String

    // Receive one translated lyric line
    let translatedText: String
    
    // Receives the romanized pronunciation
    var romanizationText: String = ""
    
    // Receive the original words and their Furigana readings
    var readingTokens: [ReadingToken] = []

    // Controls whether Furigana is displayed
    var showFurigana: Bool = false
    
    var body: some View {
        VStack(spacing: 8) {

            // Display Furigana only when enabled and available
            if showFurigana && readingTokens.contains(where: {
                !($0.reading ?? "").isEmpty
            }) {

                FuriganaView(tokens: readingTokens)

            } else {

                // Display original lyrics without Furigana
                Text(originalText)
                    .font(.system(size: 32, weight: .bold))
                    .multilineTextAlignment(.center)
            }

            // Display pronunciation when available
            if !romanizationText.isEmpty {
                Text(romanizationText)
                    .font(.system(size: 18))
                    .foregroundStyle(.secondary)
            }
            
            // Display translated lyrics
            if !translatedText.isEmpty {
                LyricsTranslatedView(translatedText: translatedText)
            }

        }
        
    }
}
