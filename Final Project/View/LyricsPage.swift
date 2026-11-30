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
    // Controls the visibility of playback controls and drag indicator
    @State private var showControls = false
    
    @State private var lyricLines: [LyricLine] = []
    
    // Receive the binding originally created in LibraryView
    @Binding var isLyricsPageOpen: Bool
    
    // Determines whether entering LyricsPage should restart playback
    let shouldRestartSong: Bool
    
    //Lets user to drag down the Lyrics Pages using Dismiss()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View { // align each view to the left
       // let lyrics = song.lyrics ?? "" // Get song lyrics; use an empty string if nil
        ZStack(alignment: .bottom){
            ScrollView{
                //Show lyrics
                VStack(alignment: .center, spacing: 28) {
                    Text(song.title ?? "Unknown Song")
                    //OLD WAY: Text(lyricText)//conver lyricText from String to a view here
                    
                    // NEW WAY: Display each parsed lyric line separately
                    ForEach(lyricLines.indices, id: \.self) { index in
                        Text(lyricLines[index].text) // just display text part
                            .font(.system(size: 28, weight: .bold))
                            .multilineTextAlignment(.center)
                    }
                }
                //Align lyrics toward the left. Making each View wide as the screen. align the contents in box to the left
                .frame(maxWidth: .infinity, alignment: .leading)
                //Give text space from the screen edges
                .padding()
                .padding(.top, 70)
            }
            .contentShape(Rectangle()) // Make the ScrollView's rectangular area tappable
            .onTapGesture {
                // What should happen when the user taps?
                showControls.toggle()
                
            }
            //.fullScreenCover() doesnt provide drag indicator :(
            if showControls {
                VStack {
                    // Downward button at the top
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.down")
                            .font(.title2)
                            .foregroundStyle(.gray)
                            .frame(width: 150, height: 100)
                            .contentShape(Rectangle())
                    }
                    .padding(.top, 10)
                    Spacer()

                    // Playback controls at the bottom
                    PlayerControlsView(musicPlayer: musicPlayer)
                }
            }
        }
        // hide the navigation button!
        .navigationBarBackButtonHidden(true)
        .onAppear{
        // Code that runs when LyricsPage appears
           // musicPlayer.playSong(song:song)
            print("Lyrics:", song.lyrics as Any)
            // Tell LibraryView that LyricsPage is now open
            isLyricsPageOpen = true
            
            // Only restart the song if requested
                if shouldRestartSong {
                    musicPlayer.playSong(song: song)
                }
        }
        .onDisappear {
            // Runs when LyricsPage disappears
            print("LyricsPage disappeared!")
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
