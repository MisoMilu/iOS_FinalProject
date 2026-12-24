//
//  LyricReading.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/12/23.
//

import Foundation

// Represents a piece of original text and its reading
struct ReadingToken { //ex: ReadingToken(text: "猫", reading: "ねこ")
    let text: String
    let reading: String?
}

// Stores the pronunciation information for one lyric line
struct LyricReading { //ex: represents an entire lyric line
    var romanization: String? = nil
    var tokens: [ReadingToken] = []
}
