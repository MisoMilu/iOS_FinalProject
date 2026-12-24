//
//  JapaneseLyricsSettingsView.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/12/23.
//

import SwiftUI

struct JapaneseLyricsSettingsView: View {

    // Connect to the Japanese settings owned by LyricsPage
    @Binding var settings: LyricsDisplaySettings

    var body: some View {

        VStack(spacing: 20) {

            Toggle("Furigana", isOn: $settings.showReadingAnnotations)

            Toggle("Romaji", isOn: $settings.showRomanization)
        }
    }
}
//#Preview {
 //   JapaneseLyricsSettingsView()
//}
