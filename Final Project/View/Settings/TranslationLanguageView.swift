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
    
        // Languages available for selection
        let languages: [NLLanguage] = [
            .english,
            .japanese,
            .korean
        ]
    
        var body: some View {
            VStack {
                Text("Translation Language")
                    .font(.title2)
                    .bold()
                
                ForEach(languages, id: \.self) { language in

                    Button {
                        // What happens when a language is selected?
                        targetLanguage = language
                        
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
