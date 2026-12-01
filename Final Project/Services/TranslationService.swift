//
//  TranslationService.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/11/29.
//

import Foundation
import Translation // Translation class provided by Apple (built-in)

// Translates original lyric lines into another language
// using Apple's built-in Translation framework.

// async: Allows the function to suspend while waiting for translations.
// throws: Allows the function to report errors if translation fails.
// -> [String]: Returns an array of translated lyric lines.

class TranslationService{
    //Organizes the translation process for your lyrics
    func translateLyrics(
        // An array containing the original lyric lines
        lyrics: [String],
        
        //Needs a TranlstionSession Object later on:
        session: TranslationSession) async throws -> [String] {
            //Translation Logic
            
            //TranslateSession.translate()
            //Returns a TranslationSession.response Object
            //Property 1: source language
            //Property 2: Target language
            
            var translatedLyrics: [String] = []
            
            for line in lyrics {
                
                // Skip empty lyric lines
                if line.isEmpty {
                        translatedLyrics.append("")
                        continue
                }

                let response = try await session.translate(line)
                translatedLyrics.append(response.targetText) // access the string property in response(TranslationSession.response) object
            }
            return translatedLyrics //Return the [String]
    }
    
}
