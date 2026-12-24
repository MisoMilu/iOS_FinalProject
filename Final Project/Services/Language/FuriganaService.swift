//
//  FuriganaService.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/11/18.
//

import Foundation // import Swift networking libaray/framework -> So you can access URLSession (a useful class for HTML) -> access method GET

import CoreFoundation //libaray provdies CFStringTokener

//handles the Furigana reading generation
import Mecab_Swift
import IPADic
import StringTools

class FuriganaService {

    // Receive Japanese text and convert it into Romaji
    func getRomaji(text: String) -> String {

        let tokenizer = CFStringTokenizerCreate( //A tokenizer breaks text into smaller pieces
            nil,
            text as CFString,
            CFRange(location: 0, length: text.utf16.count),
            kCFStringTokenizerUnitWord |
            kCFStringTokenizerAttributeLatinTranscription,
            nil
        )

        var readings: [String] = []

        // Go through each word
        while CFStringTokenizerAdvanceToNextToken(tokenizer).rawValue != 0 {

            if let reading = CFStringTokenizerCopyCurrentTokenAttribute(
                tokenizer,
                kCFStringTokenizerAttributeLatinTranscription
            ) as? String {

                readings.append(reading)
            }
        }

        // Combine generated Romaji
        let romaji = readings.joined(separator: " ")

        // Clean up incorrect romanization before returning
        return normalizeRomaji(romaji)
    }
    
    // Correct small っ (sokuon) in Apple's Romaji output
    private func normalizeRomaji(_ text: String) -> String {

        // Special case: small っ before "ch"
        let corrected = text.replacingOccurrences(
            of: #"~tsu\s*ch"#,
            with: "tch",
            options: .regularExpression
        )

        // Double the consonant following small っ
        return corrected.replacingOccurrences(
            of: #"~tsu\s*([kstpgzdbfhj])"#,
            with: "$1$1",
            options: .regularExpression
        )
    }
    
    // Convert Romaji into Hiragana
    func getHiragana(from romaji: String) -> String? {
        return romaji.applyingTransform(
            .latinToHiragana,
            reverse: false
        )
    }
    
    // Check whether a character is Kanji
    private func isKanji(_ character: Character) -> Bool {
        String(character).range(
            of: #"\p{Han}"#,
            options: .regularExpression
        ) != nil
    }
    
    // Separate a Japanese word into Kanji and surrounding Kana
    private func splitReading(
        text: String,
        reading: String
    ) -> [ReadingToken] {

        // Find the first and last Kanji in the word
        guard let first = text.firstIndex(where: { isKanji($0) }),
              let last = text.lastIndex(where: { isKanji($0) }) else {

            // No Kanji: display the original text without Furigana
            return [ReadingToken(text: text, reading: nil)]
        }

        // Separate the word into three parts
        let prefix = String(text[..<first])
        let kanji = String(text[first...last])
        let suffix = String(text[text.index(after: last)...])

        // For now, only handle continuous Kanji groups
        guard kanji.allSatisfy({ isKanji($0) }) else {
            return [ReadingToken(text: text, reading: nil)]
        }

        // Convert surrounding Katakana to Hiragana if necessary
        let prefixReading = prefix.applyingTransform(
            .hiraganaToKatakana, reverse: true
        ) ?? prefix

        let suffixReading = suffix.applyingTransform(
            .hiraganaToKatakana, reverse: true
        ) ?? suffix

        // Make sure the surrounding Kana match the reading
        guard reading.hasPrefix(prefixReading),
              reading.hasSuffix(suffixReading),
              reading.count > prefixReading.count + suffixReading.count else {
            return [ReadingToken(text: text, reading: nil)]
        }

        // Remove the surrounding Kana from the full reading
        let kanjiReading = String(
            reading
                .dropFirst(prefixReading.count)
                .dropLast(suffixReading.count)
        )

        var tokens: [ReadingToken] = []

        // Kana before Kanji: no Furigana
        if !prefix.isEmpty {
            tokens.append(ReadingToken(text: prefix, reading: nil))
        }

        // Kanji: attach Furigana
        tokens.append(ReadingToken(text: kanji, reading: kanjiReading))

        // Kana after Kanji: no Furigana
        if !suffix.isEmpty {
            tokens.append(ReadingToken(text: suffix, reading: nil))
        }
        return tokens
    }
    // Generate reading tokens for an entire Japanese lyric line
    func getFuriganaTokens(text: String) -> [ReadingToken] {

        let originalText = text as NSString

        let tokenizer = CFStringTokenizerCreate(
            nil,
            text as CFString,
            CFRange(location: 0, length: originalText.length),
            kCFStringTokenizerUnitWord |
            kCFStringTokenizerAttributeLatinTranscription,
            nil
        )

        var tokens: [ReadingToken] = []
        var lastEnd = 0

        // Go through each word
        while CFStringTokenizerAdvanceToNextToken(tokenizer).rawValue != 0 {

            // Find the position of the current word
            let range = CFStringTokenizerGetCurrentTokenRange(tokenizer)

            // Preserve any spaces or punctuation skipped by the tokenizer
            if range.location > lastEnd {
                let gap = originalText.substring(
                    with: NSRange(
                        location: lastEnd,
                        length: range.location - lastEnd
                    )
                )

                tokens.append(ReadingToken(text: gap, reading: nil))
            }

            // Extract the original Japanese word
            let word = originalText.substring(
                with: NSRange(
                    location: range.location,
                    length: range.length
                )
            )

            // Get Romaji and convert it into Hiragana
            if word.contains(where: { isKanji($0) }),
               let romaji = CFStringTokenizerCopyCurrentTokenAttribute(
                   tokenizer,
                   kCFStringTokenizerAttributeLatinTranscription
               ) as? String,
               let hiragana = getHiragana(from: normalizeRomaji(romaji)) {

                // Attach readings only to the Kanji
                tokens.append(contentsOf: splitReading(
                    text: word,
                    reading: hiragana
                ))

            } else {
                // Keep words that don't need or lack Furigana
                tokens.append(ReadingToken(text: word, reading: nil))
            }

            // Remember where the current word ends
            lastEnd = range.location + range.length
        }

        // Preserve any remaining punctuation or spaces
        if lastEnd < originalText.length {
            tokens.append(ReadingToken(
                text: originalText.substring(from: lastEnd),
                reading: nil
            ))
        }

        return tokens
    }
}
