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
    
    func fetchLyrics(trackName: String, artistName: String) async throws -> LyricsResponse {
        // Step 1: Create the LRCLIB URL - (Free & Open Lyrics Library)
        
        //We need to convert the original URL into URLComponents so we can add information to the URL that tells the API exactly which song we want.
        var url = URLComponents(string: "https://lrclib.net/api/get")!
        url.queryItems = [
            URLQueryItem(name: "track_name", value: trackName),
            URLQueryItem(name: "artist_name", value: artistName)
        ]//Query Paramters: pieces of information you add to a URL to tell an API what specific data you want.
        
        // Read the new url with the Searched Query. if the search terms are bad, return error
        guard let new_url = url.url else { // guard checks for valid URL, then  allow sending new request to API
            throw URLError(.badURL)
        }

        // Step 2: Use URLSession to retrieve data
        do {
            let (data, _) = try await URLSession.shared.data(from: new_url) //data is the JSON object. guard makes new_url accessible
            print("Successfully retrieved data!")//guard let makes the unwrapped variable available in the surrounding scope.
            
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
