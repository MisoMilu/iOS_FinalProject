//
//  TranslationLanguageView.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/12/22.
//

import SwiftUI
import NaturalLanguage

struct TranslationLanguageView: View {
    // Connect to the target language stored in LyricsPage
    //Use @Binding so it can modify that same target language
        @Binding var targetLanguage: NLLanguage
    
        // Access SwiftUI's built-in navigation dismissal action
        @Environment(\.dismiss) private var dismiss
    
        // Languages available for selection
        //these are language identifiers already defined by Apple
        let languages: [NLLanguage] = [
            .english,
            .japanese,
            .korean
        ]
    
        var body: some View {
            // Displays the list of languages
            VStack {
                Text("Translation Language")
                    .font(.title2)
                    .bold()
                
                ForEach(languages, id: \.self) { language in

                    Button {
                        // Update the selected language
                        targetLanguage = language

                        // Navigate back to LanguageSettingsView
                        dismiss()
                    } label: {
                        Text(
                            Locale.current.localizedString(
                                forLanguageCode: language.rawValue
                            ) ?? "Unknown Language"
                        )
                    }
                }
            }
        }
}

//#Preview {
//    @Previewable @State var targetLanguage: NLLanguage = .english
//
//    TranslationLanguageView(
//        targetLanguage: $targetLanguage
//    )
//}
