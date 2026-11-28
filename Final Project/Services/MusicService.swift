//
//  MusicService.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/11/18.
//

//Which songs are in my library? Getters of album and songs
import Foundation

import MediaPlayer // iOS built-in library - access user's apple music library. but it is not HTTP API

class MusicService {
    func requestPermission() async -> Bool{ // async declares a function can be suspended (needs wait )
        // function definition -> first part that user request permission
        print("Requesting permission...")

       // MPMediaLibrary.requestAuthorization{ status in // status is the result of the requestAuthorization (waits for user input)
            // they keyword 'in' seperates the input (status variable -> stores user input), to after 'in', when the body begins
            // MPMediaLibrary = a class in Meida Player -> manage music library access
      //      if status == .authorized{
        //        print("Permission granted!")
       //     }else{
        //        print("Permission not granted")
       //     }
            
      //  }
        let status = await MPMediaLibrary.requestAuthorization() //Status is the result of requestAuthorization (waits for user.requestAuthorization() returns a enum type and stores in STATUS
            // List of ENUMS values
            // MPMediaLibraryAuthorizationStatus.authorized
            // MPMediaLibraryAuthorizationStatus.denied
        return status == MPMediaLibraryAuthorizationStatus.authorized // returns a BOOLEAN if the enum value match
        
    }
    
    
    // Define 3 get functions
    // 1. getAlbum()
    // 2. getPlaylist()
    // 3. getSOngs()
    
    // MediaPlayer has a class called: MPMediaQuery
        // MPMediaQuery comes with different methods that returns different types of Objects
        // query = MPMediaQuery.playlists() // Returns a MPMediaQuery object, configured to retrieve songs
        // songs = query.items // Returns [MPMediaItem]? — an optional array of media item. items is a instance property
        // what is ??
            //'expected value' ?? 'default value'  If expected is none (nil), use
    func getAlbum() -> [MPMediaItemCollection]{ // return type is an array of
        let albums = MPMediaQuery.albums().collections ?? [] //collections: Groups of songs, such as playlists or albums. already an instance property / field
        return albums
    }
    func getPlaylist() -> [MPMediaItemCollection]{ // MPMediaPlaylist is a more specific type of MPMediaItemCollection
        let playlist = MPMediaQuery.playlists().collections ?? []
        return playlist
    }
    func getSongs()->[MPMediaItem]{
        let songs = MPMediaQuery.songs().items ?? []  // [] is default value
        return songs
    }
    
    //musicService.getSongs() → Retrieves all songs in the user's music library.
    
    
    
   // album.items → Retrieves only the songs belonging to that particular album.
    
    
}

