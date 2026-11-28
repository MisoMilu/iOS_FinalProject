//
//  LyricService.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/11/18.
//

//Retrieves lyrics from an API.

import Foundation // import libaray
import MediaPlayer

//Returns decoded Swift object
class LyricService{ // see slides of meeting 7
    func fetchLyrics() async throws -> LyricsResponse {
        // Step 1: Create the LRCLIB URL
        let url = URL(string: "https://lrclib.net/api/get")!

        // Step 2: Use URLSession to retrieve data
        do {
            let (data, _) = try await URLSession.shared.data(from: url) //data is the JSON object
            print("Successfully retrieved data!")
            
            // Step 3: Decode the JSON into LyricsResponse
            var info = try JSONDecoder().decode(LyricsResponse.self, from: data) //Decode to swift object
            
            // Step 4: Return the decoded result
            return info

        } catch {
            print("Failed:", error)
            throw error
        }
    }
    
}
