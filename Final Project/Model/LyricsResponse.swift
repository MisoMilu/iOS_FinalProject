//
//  LyricsResponse.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/11/28.
//

import Foundation
// The JSON object we got from the APi and this is the swift object version

struct LyricsResponse: Decodable {
    let plainLyrics: String?
    let syncedLyrics: String? // we kept accessing {response.syncedLyrics}
}
