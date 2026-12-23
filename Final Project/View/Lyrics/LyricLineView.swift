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

    var body: some View {
        // Your code here
        VStack(spacing: 8) {
            //Display Lyric Line View (original lyrics)
            Text(originalText)
                .font(.system(size: 28, weight: .bold))
                .multilineTextAlignment(.center)
            
            // Display translated lyrics
            
            if !translatedText.isEmpty {
                LyricsTranslatedView(translatedText: translatedText)
            }

        }
        
    }
}
