//
//  LyricsDisplaySetting.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/12/23.
//

import Foundation

// Stores display preferences shared by all languages
struct LyricsDisplaySettings {

    // Display the original lyrics
    var showOriginal: Bool = true

    // Display readings above characters
    // Examples: Japanese Furigana, Chinese Pinyin
    var showReadingAnnotations: Bool = false

    // Display pronunciation using Latin letters
    // Examples: Japanese Romaji, Korean romanization
    var showRomanization: Bool = false

    // Display translated lyrics
    var showTranslation: Bool = false
}
