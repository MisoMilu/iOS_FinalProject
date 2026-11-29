//
//  MiniPlayerView.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/11/29.
//

import SwiftUI
import MediaPlayer

struct MiniPlayerView: View {
    
    //Received shared musicPlayer
    @ObservedObject var musicPlayer: MusicPlayer
    
    // Receive the binding from LibraryView
    @Binding var openLyricsPage: Bool
    
    var body: some View {
        HStack {
            
            if let artwork = musicPlayer.currentSong?.artwork{ // Alblum art could be nil or not
                // Only executes if the artwork exists
                
                // 1. Album artwork
                // Convert MPMediaItemArtwork into a UIImage
                
                // artwork.image(at:) returns an optional UIImage (UIImage?).
                // Use if let to safely unwrap it into a regular UIImage.
                // Only display the image if it exists.
                if let image = artwork.image(at: CGSize(width: 50, height: 50)) {
                    // Convert UIImage into a SwiftUI Image view
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 50, height: 50)
                        .cornerRadius(8)
                }
                
            }
            // 2. Song title and artist
            VStack(alignment:.leading){
                Text(musicPlayer.currentSong?.title ?? "Unknown Title")
                Text(musicPlayer.currentSong?.artist ?? "Unknown Artist")
                    .font(.caption)
            }
    
            // 3. Play/Pause button
            Spacer()
            Button{
                if musicPlayer.isPlaying{
                    musicPlayer.pauseSong()  // Pauses the actual music
                    //musicPlayer.isPlaying.toggle()       // Changes true → false
                }else{
                    musicPlayer.resumeSong()
                    //musicPlayer.isPlaying.toggle()
                }
                
            }label:{
                Image(systemName: musicPlayer.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                    .font(.system(size: 40))
            }
            
        }
        .contentShape(Rectangle())
        .onTapGesture {
            openLyricsPage = true
       
        // Debug: Check whether the tap gesture works
            print("Mini Player tapped:", openLyricsPage)
        }
        .padding()
        .background(.regularMaterial)
        .cornerRadius(12)
        .padding(.horizontal)
    }
}
