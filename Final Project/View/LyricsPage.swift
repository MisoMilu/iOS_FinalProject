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
    
    // OLD WAY let musicPlayer = MusicPlayer()
    //NEW WAY
    @ObservedObject var musicPlayer: MusicPlayer
    
    let lyricService = LyricService()
    @State  private var lyricText = "Loading lyrics..." // @State's default value
    @State private var showControls = true
    @State private var lyricLines: [LyricLine] = []
    
    // Receive the binding originally created in LibraryView
    @Binding var isLyricsPageOpen: Bool
 
    var body: some View { // align each view to the left
       // let lyrics = song.lyrics ?? "" // Get song lyrics; use an empty string if nil
        ZStack(alignment: .bottom){
            ScrollView{
                //Show lyrics
                VStack(alignment: .leading){
                    Text(song.title ?? "Unknown Song")
                    //OLD WAY: Text(lyricText)//conver lyricText from String to a view here
                    
                    // NEW WAY: Display each parsed lyric line separately
                    ForEach(lyricLines.indices, id: \.self) { index in
                        Text(lyricLines[index].text) // just display text part
                    }
                }
                //Align lyrics toward the left. Making each View wide as the screen. align the contents in box to the left
                .frame(maxWidth: .infinity, alignment: .leading)
                //Give text space from the screen edges
                .padding()
            }
            .contentShape(Rectangle()) // Make the ScrollView's rectangular area tappable
            .onTapGesture {
                // What should happen when the user taps?
                showControls.toggle()
                
            }
            
            if showControls{
                PlayerControlsView(musicPlayer: musicPlayer)
            }
        }
        .onAppear{
        // Code that runs when LyricsPage appears
        //Start music when the overall page appears
            musicPlayer.playSong(song:song)
            print("Lyrics:", song.lyrics as Any)
            // Tell LibraryView that LyricsPage is now open
            isLyricsPageOpen = true
        }
        .onDisappear {
            // Runs when LyricsPage disappears
            isLyricsPageOpen = false
        }
        .task{
            //.task is a SwiftUI view modifier that lets you run asynchronous code associated with a view.
            //Fetch lyrics when the overall page appears
            // Your existing LRCLIB API code
            do {
                let response = try await lyricService.fetchLyrics(// call fetchLyrics() from the API
                trackName: song.title ?? "",
                artistName: song.artist ?? ""
                )
                
                // Store the raw lyrics string (big chunch of String)
                lyricText = response.syncedLyrics ?? "No lyrics avaliable"
                
                // Create an instance of our lyrics parser
                let parser = LyricsParser()

                // Convert the synchronized lyrics string into an array of LyricLine
                lyricLines = parser.parse(lyrics: lyricText)
            }
            catch{
                //Because lyricsText is marked with @State, SwiftUI knows its value changed and updates the existing Text(lyricsText) view.
                lyricText = "Failed to load lyrics"
            }
        }
    }
}

//#Preview {
 //   LyricsPage()
//}
