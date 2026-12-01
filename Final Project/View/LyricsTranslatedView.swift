//
//  LyricsTranslatedView.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/11/29.
//

import SwiftUI

struct LyricsTranslatedView: View {
    //SwiftUI view, not an array
    // Receive one translated lyric line
    // SwiftUI views are typically structs
    let translatedText: String
    
    var body: some View {
        Text(translatedText)
            .font(.system(size: 18))
            .foregroundStyle(.gray)
            .multilineTextAlignment(.center)
    }
}

//#Preview {
//   LyricsTranslatedView(translatedText: "Meow meow meow")
//}
