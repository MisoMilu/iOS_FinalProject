//
//  LanguageSettingsView.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/12/22.
//

import SwiftUI
import NaturalLanguage

struct LanguageSettingsView: View {
    //Connect with Lyrics Page (the parent who controls visibility)
    @Binding var showLanguageSettings: Bool
    // Receive and modify all lyric display preferences
    @Binding var displaySettings: LyricsDisplaySettings
    
    // Receive the automatically detected language
    let detectedLanguage: NLLanguage?

    // Receive and modify the user's selected target language
    @Binding var targetLanguage: NLLanguage
    
    var body: some View {
            VStack(spacing: 20) {
                Text("Language Settings")
                    .font(.title2)
                    .bold()
                
                // NEW: Display the detected language
                if let language = detectedLanguage {
                    Text(
                        Locale.current.localizedString(
                            forLanguageCode: language.rawValue
                        ) ?? "Unknown Language"
                    )
                    .font(.caption)
                    .foregroundStyle(.secondary)
                }
                // Display Japanese-specific options only for Japanese songs
                if detectedLanguage == .japanese {
                    JapaneseLyricsSettingsView(
                        settings: $displaySettings
                    )
                }
                
                // Allow the user to show or hide translations
                Toggle("Show Translation", isOn: $displaySettings.showTranslation)
                
                //button between show translation and done button
                NavigationLink {
                    // Destination page
                    TranslationLanguageView(
                        targetLanguage: $targetLanguage
                    )
                } label:{
                    HStack {
                        Text("Translate to")
                        
                        Spacer()
                        
                        // Display the currently selected target language
                        Text(
                            Locale.current.localizedString(
                                forLanguageCode: targetLanguage.rawValue
                            ) ?? "Unknown Language"
                        )
                        
                        Image(systemName: "chevron.right")
                    }
                }
                
                
                Button("Done") {
                    showLanguageSettings = false
                }
            }
            .padding(24)
    }
}
