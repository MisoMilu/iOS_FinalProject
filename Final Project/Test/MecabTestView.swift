//
//  MecabTestView.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/12/24.
//

import SwiftUI
import Mecab_Swift
import IPADic
import StringTools // NEW

struct MecabTestView: View {
    var body: some View {
        Button("Test MeCab") {
            testReading()
        }
    }

    private func testReading() {
        do {
            // Load the Japanese dictionary
            let dictionary = IPADic()

            // Create a tokenizer using the dictionary
            let tokenizer = try Tokenizer(dictionary: dictionary)

            // Japanese sentence for testing
            let text = "明日は学校に行きます。"

            // Break the sentence into tokens and generate readings
            let tokens = tokenizer.tokenize(
                text: text,
                transliteration: .hiragana
            )

            // Print information about each token
            for token in tokens {
                print(token.base, token.reading, token.partOfSpeech)
            }
            // Generate furigana only for Kanji
            let annotations = tokenizer.furiganaAnnotations(
                for: text,
                transliteration: .hiragana,
                options: [.kanjiOnly]
            )

            // Inspect the generated annotations
            for annotation in annotations {
                // Extract the original kanji using its range
                let kanji = String(text[annotation.range])

                // Retrieve the corresponding hiragana
                let reading = annotation.reading

                print(kanji, "→", reading)
            }

        } catch {
            print("MeCab error:", error)
        }
    }
}

#Preview {
    MecabTestView()
}
