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
    
    @State var albums: [MPMediaItemCollection] = []
    @State var playlist: [MPMediaItemCollection] = []
    @State var songs: [MPMediaItem] =  []
    
    // Tracks whether the user is currently on LyricsPage (hide MiniPlayer)
    @State private var isLyricsPageOpen: Bool = false
    
    // Controls whether to present LyricsPage from the Mini Player
    @State private var openLyricsPage: Bool = false
    
    // Retrieve albums, playlists, and songs
    let musicService = MusicService()

    // Observe the shared music playback system UI (passed from ContentView)
    @ObservedObject var musicPlayer: MusicPlayer
    
    
    // This only creates an array describing how the columns should look.
    let columns = [
        GridItem(.flexible(), spacing: 6),
        GridItem(.flexible(), spacing: 6),
        GridItem(.flexible(), spacing: 6)
    ]
    
    var body: some View {
        ZStack(alignment:.bottom){
            NavigationStack{
                ScrollView{
                    VStack{
                        Text("My Playlists")
                            .font(.largeTitle)
                            .bold()
                        //LazyGRid puts the alumn name in grid form
                        LazyVGrid(columns: columns, spacing: 24){
                            //persistentID helps SwiftUI identify each playlist individually when the array changes.
                            ForEach(albums,id: \.persistentID){ album in
                                //each album needs its own clickable image.
                                NavigationLink{
                                    //After-click destination
                                    AlbumDetailPage(album: album, musicPlayer: musicPlayer, isLyricsPageOpen: $isLyricsPageOpen) //// $ Give me a connection to the original state
                                    //Next To-Do: show the individual songs - in another file
                                    
                                }label:{
                                    //clickable content
                                    //Display album
                                    VStack{
                                        
                                        //1. UiImage
                                        if let artwork = album.representativeItem?.artwork{
                                            // This checks whether an MPMediaItemArtwork object exists. if its nil, run else-block
                                            if let actual_image = artwork.image(at: CGSize(width: 300, height: 300)){
                                                //This checks whether an image exists in the MPMediaItemArtwork object
                                                //If it does exist, print out the Image we retrieved
                                                Image(uiImage: actual_image)
                                                    .resizable() //Allows SwiftUI to resize the image.
                                                    .scaledToFill()//Makes the image fill its frame while preserving its proportions.
                                                    .frame(width: 100, height:100)
                                                    .clipped()
                                                
                                            }else{
                                                Image(systemName: "music.note")
                                            }
                                        }else{
                                            //Default art for Empty artwork
                                            Image(systemName: "music.note")
                                        }
                                        //2. Title
                                        //confusing part: we only read the top song in each album to figure out what kind of albums there are. because the album title is not stored in the albumn object
                                        // album → a collection of songs.
                                        // representativeItem → one song from that collection.
                                        // albumTitle → the album name stored in that song's metadata.
                                        Text(album.representativeItem?.albumTitle ?? "Unknown album") // album title is optional
                                            .font(.caption)
                                            .lineLimit(1) // Limit text to be only 1 line
                                            .fixedSize(horizontal: true, vertical: false)//Let the text keep its full natural width
                                            .frame(width: 100, alignment: .leading)
                                            .clipped()// cut natrually
                                    }
                                }
                            }
                        }
                    }
                    // Initially, ForEach has no albums to display. Once .onAppear fills the @State array, SwiftUI reevaluates the view and ForEach displays the albums.
                    
                    //tells SwiftUI to retrieve your albums when the view appears.
                    .onAppear{ // use onAppeart on Scroll Veiw
                        albums = musicService.getAlbum()
                        playlist = musicService.getPlaylist()
                        songs = musicService.getSongs()
                    }
                    
                }
            }
            // Show Mini Player only when:
            // 1. A song has been selected
            // 2. The user is NOT on LyricsPage
                if musicPlayer.currentSong != nil && !isLyricsPageOpen{
                    MiniPlayerView(musicPlayer: musicPlayer, openLyricsPage: $openLyricsPage)
                }
        }
            // fullScreenCover presents another view over the entire screen.
            // isPresented requires a binding to a Boolean.
            // When openLyricsPage becomes true, SwiftUI presents the content
            // inside the following closure
            // If showControls is true, display the drag indicator.
            // Otherwise, hide the drag indicator.
            .fullScreenCover(isPresented: $openLyricsPage) {
                    // currentSong is optional (MPMediaItem?).
                   // Use if let to safely unwrap it into an MPMediaItem.
                   if let song = musicPlayer.currentSong {
                       LyricsPage(
                            // Pass the currently selected song
                           song: song,
                           // Pass the same shared observable MusicPlayer
                           musicPlayer: musicPlayer,
                           // Allow LyricsPage to control Mini Player visibility
                           isLyricsPageOpen: $isLyricsPageOpen,
                           // Do not restart playback when entering
                           // LyricsPage from the Mini Player
                           shouldRestartSong: false
                       )
                   }
               }
       
        
    }
}


//#Preview("LibraryView") {
//    LibraryView()
//}
