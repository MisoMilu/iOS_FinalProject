//
//  LyricsContentView.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/12/23.
//

import SwiftUI

// Displays the entire list of lyrics.
// Separates lyric display logic from LyricsPage.
struct LyricsContentView: View {

    // Receive the original parsed lyrics
    let lyricLines: [LyricLine]

    // Receive the translated lyrics
    let translatedLyrics: [String]

    // Receive pronunciation information for each lyric line
    let lyricReadings: [LyricReading]

    // Receive all lyric display preferences
    let settings: LyricsDisplaySettings

    var body: some View {

        // Loop through the original lyric indices
        // to access the corresponding translations and readings
        ForEach(lyricLines.indices, id: \.self) { index in
            LyricLineView(
                originalText: lyricLines[index].text,

                // Display translation if enabled and available
                translatedText: translatedLyrics.indices.contains(index)
                    && settings.showTranslation
                    ? translatedLyrics[index]
                    : "",

                // Display romanization if enabled and available
                romanizationText: lyricReadings.indices.contains(index)
                    && settings.showRomanization
                    ? (lyricReadings[index].romanization ?? "")
                    : "",

                // Retrieve reading tokens for this line
                readingTokens: lyricReadings.indices.contains(index)
                    ? lyricReadings[index].tokens
                    : [],

                // Pass the annotation display preference
                showFurigana: settings.showReadingAnnotations
            )
        }
    }
}
