//
//  TranslationCacheService.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/12/23.
//

import Foundation
import SwiftData
//— handles database operations - like storing translated lyrics so user doesnt have to wait so long

class TranslationCacheService {

    // Save a translated lyric object to the database
    func saveTranslation(
        translation: CachedTranslation,
        context: ModelContext
    ) throws {

        // Check whether this translation already exists
        let existingTranslation = try getCachedTranslation(
            songID: translation.songID,
            sourceLanguage: translation.sourceLanguage,
            targetLanguage: translation.targetLanguage,
            context: context
        )

        if let existing = existingTranslation {

            // Update the existing record
            existing.originalLyrics = translation.originalLyrics
            existing.translatedLyrics = translation.translatedLyrics

        } else {

            // Insert a new record
            context.insert(translation)
        }

        // Save the changes
        try context.save()
    }
   
    func getCachedTranslation(
        songID: String,
        sourceLanguage: String,
        targetLanguage: String,
        context: ModelContext
    ) throws -> CachedTranslation? { //returns CachedTranslation?

        // Search the database
        //SwiftData provides something called FetchDescriptor, which describes what data we want to retrieve and which conditions it must satisfy.
        // Define the conditions for searching the database
        let predicate = #Predicate<CachedTranslation> { record in

            record.songID == songID && //A record is one individual entry stored in a database.
            record.sourceLanguage == sourceLanguage &&
            record.targetLanguage == targetLanguage
        }
        
        // Describe which database records we want to retrieve
        let descriptor = FetchDescriptor<CachedTranslation>(
            predicate: predicate
        )
        // Retrieve records matching our search conditions
        let results = try context.fetch(descriptor)
        
        // Return the first matching record, or nil
        return results.first

    }
}
