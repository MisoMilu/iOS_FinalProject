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
            
         
            // OLD WAY: Create an empty array to store translated lyrics
            // var translatedLyrics: [String] = []

            // NEW WAY: Create an array of empty strings
            // Same number of elements as the original lyrics
            var translatedLyrics = Array(
                repeating: "",
                count: lyrics.count
            )

            // Store all translation requests for batch translation
            var requests: [TranslationSession.Request] = []

            // Store the original index of each lyric line
            var originalIndices: [Int] = []

            // OLD WAY: Translate each lyric line individually
            /*
            for line in lyrics {

                // Skip empty lyric lines
                if line.isEmpty {
                    translatedLyrics.append("")
                    continue
                }

                let response = try await session.translate(line)

                translatedLyrics.append(response.targetText)
                // Access the string property in the
                // response (TranslationSession.Response) object
            }
            */

            // NEW WAY: Batch translation

            // 1. Loop through the lyrics and prepare requests
            for index in lyrics.indices {

                // Skip empty lyric lines
                if lyrics[index].isEmpty {
                    continue
                }

                // Create a translation request for each lyric line
                let request = TranslationSession.Request(
                    sourceText: lyrics[index]
                )

                // Add the request to the requests array
                requests.append(request)

                // Remember the original index of the lyric line
                originalIndices.append(index)
            }

            // If there are no requests, skip translation
            if requests.isEmpty {
                return translatedLyrics
            }

            /* 2. Send all requests together to Apple's TranslationSession
             Instead of calling translate() for every lyric line
             Call translations() only once outside the for loop
             */

            let responses = try await session.translations(
                from: requests
            )

            // 3. Store the translated lyrics in their original positions
            for index in responses.indices {

                translatedLyrics[originalIndices[index]] =
                    responses[index].targetText

                // Access the string property in the
                // response (TranslationSession.Response) object
            }

            return translatedLyrics // Return the [String]
        
    }
    
}
