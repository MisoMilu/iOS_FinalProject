//
//  LyricsPage.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/11/28.
//

import SwiftUI
import MediaPlayer

//Displays lyrics on the screen

struct LyricsPage: View {
    
    let song: MPMediaItem // user selected song passed into LyricsPage
    let musicPlayer = MusicPlayer()
    
    var body: some View { // align each view to the left
        let lyrics = song.lyrics ?? "" // Get song lyrics; use an empty string if nil
        
        VStack(alignment: .leading){ //
            // We will display lyrics here
            Text(song.title ?? "Unknown Song")

            Text(lyrics.isEmpty ? "No lyrics available" : lyrics)// If lyrics are empty, show a message; otherwise, display the lyrics
            
        }
        .frame(maxWidth: .infinity, alignment: .leading) // Making each View wide as the screen. align the contents in box to the left
        //add space top left right 
        .padding()
        .onAppear{
        // Code that runs when this view appears
            musicPlayer.playSong(song:song)
            print("Lyrics:", song.lyrics as Any)
        }
    }
}

//#Preview {
 //   LyricsPage()
//}
