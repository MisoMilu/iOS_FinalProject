//
//  LyricLine.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/11/28.
//

//Represents one lyric line and its timestamp
import Foundation

//LRCLIB gives us [00:15.50] Second line
struct LyricLine {
    let time: Double // When this lyric line starts, in seconds
    let text: String // The actual lyric text
}
