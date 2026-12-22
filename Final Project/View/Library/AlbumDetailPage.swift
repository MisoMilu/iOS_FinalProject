//
//  AlbumDetailPage.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/11/23.
//

import SwiftUI
import MediaPlayer

struct AlbumDetailPage: View {
    
    //Because that property has no default value, Swift automatically generates an initializer that accepts an album.
    let album: MPMediaItemCollection
    let index: Int = 0
    
    // Observe the shared music playback system UI (passed from LibraryView)
    @ObservedObject var musicPlayer: MusicPlayer
    
    // Receive a binding to the Boolean owned by LibraryView
    @Binding var isLyricsPageOpen: Bool
    
    var body: some View {
        ScrollView{
            VStack{
                ForEach(0..<album.items.count, id: \.self) { index in  //Iterable: album.items.indices(array of indices)
                    let song = album.items[index]
                    NavigationLink { // handles user press
                        
                        //the $ means you're passing a binding to the property, rather than just its current value.
                        //$ Pass Binding to another view
                        //isLyricsPageOpen     // Pass the current Boolean value
                        //$isLyricsPageOpen    // Pass a binding to the Boolean
                        
                        LyricsPage(song: song, musicPlayer: musicPlayer, isLyricsPageOpen: $isLyricsPageOpen, shouldRestartSong: true)
                    } label: {
                        HStack(){
                            Text("\(index + 1)")
                            Text(song.title ?? "Unknown song")
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    Divider()
                    // Closes NavigationLink

                }
            }
        }
        
    }

}

//#Preview{
//    AlbumDetailPage()
//}
