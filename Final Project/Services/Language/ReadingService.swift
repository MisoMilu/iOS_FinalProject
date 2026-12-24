//
//  ReadingService.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/12/23.
//

import Foundation
import NaturalLanguage

class ReadingService {

    // Access the Japanese reading service
    private let furiganaService = FuriganaService()

    // Generate readings for one lyric line
    func getReading(text: String, language: NLLanguage?) -> LyricReading {

        switch language {
        case .japanese:

            // Generate Romaji for the entire lyric line
            let romaji = furiganaService.getRomaji(text: text)

            // Generate individual Furigana tokens
            let tokens = furiganaService.getFuriganaTokens(text: text)

            // Return both types of pronunciation information
            return LyricReading(
                romanization: romaji,
                tokens: tokens
            )

        default:
            // No reading functionality for this language yet
            return LyricReading()
        }
    }
}
