//
//  FuriganaView.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/12/23.
//

import SwiftUI //Another Apple framework for building
import UIKit
import CoreText

//CTRubyAnnotation    Attaches small reading text to the original characters

// Displays Japanese text with native Ruby annotations
struct FuriganaView: UIViewRepresentable {

    let tokens: [ReadingToken]

    // Create the UIKit label
    func makeUIView(context: Context) -> UILabel {

        let label = UILabel()

        // Allow multiple lines
        label.numberOfLines = 0
        label.textAlignment = .center
        label.lineBreakMode = .byWordWrapping

        label.setContentCompressionResistancePriority(
            .defaultLow,
            for: .horizontal
        )

        return label
    }

    // Update the label whenever the data changes
    func updateUIView(_ label: UILabel, context: Context) {

        let result = NSMutableAttributedString(string: "")
        // Create a paragraph style to control text layout
          let paragraphStyle = NSMutableParagraphStyle()

          paragraphStyle.alignment = .center
          paragraphStyle.lineBreakMode = .byWordWrapping
          paragraphStyle.lineSpacing = 18

        for token in tokens {

            // Set the appearance of the original lyrics
            var attributes: [NSAttributedString.Key: Any] = [
                .font: UIFont.systemFont(ofSize: 32, weight: .bold),
                .foregroundColor: UIColor.label,
                .paragraphStyle: paragraphStyle
            ]

            // Attach Furigana only when a reading exists
            if let reading = token.reading, !reading.isEmpty {

                let ruby = CTRubyAnnotationCreateWithAttributes(
                    .center,
                    .auto,
                    .before,
                    reading as CFString,
                    [
                        kCTRubyAnnotationSizeFactorAttributeName: 0.5
                    ] as CFDictionary
                )

                attributes[
                    NSAttributedString.Key(
                        kCTRubyAnnotationAttributeName as String
                    )
                ] = ruby
            }

            // Add the original text and its attributes
            result.append(NSAttributedString(
                string: token.text,
                attributes: attributes
            ))
        }

        label.attributedText = result
    }

    // Allow SwiftUI to calculate the wrapped text height
    func sizeThatFits(
        _ proposal: ProposedViewSize,
        uiView: UILabel,
        context: Context
    ) -> CGSize? {

        guard let width = proposal.width,
              width.isFinite else {
            return nil
        }

        let size = uiView.sizeThatFits(
            CGSize(width: width, height: .greatestFiniteMagnitude)
        )

        // Reserve additional vertical space for Furigana
        return CGSize(
            width: width,
            height: ceil(size.height) + 24
        )
    }
}

#Preview {
    FuriganaView(tokens: [
        ReadingToken(text: "学校", reading: "がっこう"),
        ReadingToken(text: "へ", reading: nil),
        ReadingToken(text: "行", reading: "い"),
        ReadingToken(text: "きます", reading: nil)
    ])
    .padding()
}
