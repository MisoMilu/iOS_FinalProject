//
//  FuriganaResponse.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/12/23.
//

import Foundation


// Represents the response received from the API
struct FuriganaResponse: Decodable {
    let result: FuriganaResult
}

// Contains the array of Japanese words
struct FuriganaResult: Decodable {
    let word: [FuriganaWord]
}

// Represents one Japanese word and its readings
struct FuriganaWord: Decodable {
    let surface: String
    let furigana: String?
    let roman: String?
    let subword: [FuriganaWord]?
}
