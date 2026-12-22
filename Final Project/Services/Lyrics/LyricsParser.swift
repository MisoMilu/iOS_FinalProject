//
//  LyricsParser.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/11/28.
//
//Converts timestamped lyrics into individual LyricLine values

import Foundation


struct LyricsParser {

    // Convert synchronized lyrics text into LyricLine objects
    func parse(lyrics: String) -> [LyricLine] {

        // Split the synchronized lyrics into separate lines
        // "\n" represents a newline character
        
       // """
       // Before
       // [00:10.00] First line
      //  [00:15.50] Second line
      //  [00:20.00] Third line
      //  """
        
        let lines = lyrics.components(separatedBy: "\n")
      //  """
      //  After: returns String of array[
      //  "[00:10.00] First line",
      //  "[00:15.50] Second line",
      //  "[00:20.00] Third line"
      //  ]
      //  """
        //At the end we need to return array of lyrics
        var array_of_lyrics: [LyricLine] = []
        
        for line in lines{
            let parts = line.components(separatedBy: "]")
            //After:
            //parts[0] // "[00:15.50"
            //parts[1] // " Second line"]
            
            
            // Check that parts contains at least 2 elements.
            // If not, skip this lyric line to avoid an index-out-of-range error.
            guard parts.count >= 2 else {
                continue
            }
            
            let timestamp = parts[0].dropFirst()
            let single_Lyric = parts[1].trimmingCharacters(in: .whitespaces)
            
            // Separate the minutes and seconds
            //[00:15.50] -> [00, 15.50]
            let timeParts = timestamp.components(separatedBy: ":")
            
            // Make sure there are exactly two time components
            // Convert both strings into Double values
            guard timeParts.count == 2,
                  let minutes = Double(timeParts[0]),
                  let seconds = Double(timeParts[1])
                    else {
                // Invalid timestamp: skip this lyric line
                continue
            }
            // guard checks whether all required conditions are satisfied.
            // guard let safely unwraps optional values (Double? -> Double).
            // If any condition fails, the else block runs.
            // continue skips the current lyric line and moves to the next
            // iteration of the for loop, instead of stopping the entire parser.
            
            let totalSeconds = minutes * 60 + seconds
            
            // Create one LyricLine object using the parsed timestamp and lyric text
            let lyricLine = LyricLine(time: totalSeconds,text: single_Lyric)
            
            //Aff each song to array of lyrics
            array_of_lyrics.append(lyricLine)
        }
        return array_of_lyrics
    }
}


