//
//  CachedTranslation.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/12/23.
//

import Foundation
import SwiftData

@Model //Defines what the data looks like //Retrieves a value or capability from the SwiftUI environment
class CachedTranslation {
    // Identifies the song
       var songID: String

       // Original language code
       var sourceLanguage: String

       // Requested language code
       var targetLanguage: String

       // Checks whether the original lyrics have changed
       var originalLyrics: [String]

       // Stores the translation
       var translatedLyrics: [String]
    
    init(
        songID: String,
        sourceLanguage: String,
        targetLanguage: String,
        originalLyrics: [String],
        translatedLyrics: [String]
    ) {
        // self.sourceLanguage — the property belonging to the object
        // sourceLanguage — the input parameter received by the initializer
        self.songID = songID
        self.sourceLanguage = sourceLanguage
        self.targetLanguage = targetLanguage
        self.originalLyrics = originalLyrics
        self.translatedLyrics = translatedLyrics
    }

}
