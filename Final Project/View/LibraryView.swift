//
//  LibraryView.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/11/22.
//

import SwiftUI
import MediaPlayer

struct LibraryView: View {
    // Create three arrays to store the retrieved data from MusicService/MusicPlayer
    // 1. getAlbum()
    // 2. getPlaylist()
    // 3. getSOngs()
    
    // MediaPlayer framework(library)contains different types of objects
    //we use 3 types of objects 1. MPMediaPlaylist (playlist)
    //                          2. MPMediaItemCollection(album)
    //                          3. MPMediaItem(songs)
    let musicService =  MusicService()
    
    @State var albums: [MPMediaItemCollection] = []
    @State var playlist: [MPMediaItemCollection] = []
    @State var songs: [MPMediaItem] =  []
    
    var body: some View {
        ScrollView{
            VStack{
                Text("My Playlists")
                    .font(.largeTitle)
                    .bold()
                
                        //persistentID helps SwiftUI identify each playlist individually when the array changes.
                ForEach(albums,id: \.persistentID){ album in
                    //Display album
                    
                    //confusing part: we only read the top song in each album to figure out what kind of albums there are. because the album title is not stored in the albumn object
                            
                    // album → a collection of songs.
                    // representativeItem → one song from that collection.
                    // albumTitle → the album name stored in that song's metadata.
                    Text(album.representativeItem?.albumTitle ?? "Unknown album") // album title is optional
                }

            }
        }
       // Initially, ForEach has no albums to display. Once .onAppear fills the @State array, SwiftUI reevaluates the view and ForEach displays the albums.
        .onAppear{ // use onAppeart on Scroll Veiw
            albums = musicService.getAlbum()
            playlist = musicService.getPlaylist()
            songs = musicService.getSongs()
            
            
        }
        
       
        
    }
}

#Preview {
    LibraryView()
}
