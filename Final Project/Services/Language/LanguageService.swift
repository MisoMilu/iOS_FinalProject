//
//  LanguageService.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/11/29.
//

import Foundation
import NaturalLanguage // Apple built in library to detect language

// By AI a lot
class LanguageService {

    // Receive lyrics and return the detected language
    func detectLanguage(lyrics: String) -> NLLanguage? {

        let language = NLLanguageRecognizer.dominantLanguage(
            for: lyrics
        )
        return language
    }
}

