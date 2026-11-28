//
//  MusicPlayer.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/11/28.
//

//Which song is playing, and at what time? Controls play and pause of the song
import Foundation
import MediaPlayer

class MusicPlayer{
    
    let player = MPMusicPlayerController.applicationQueuePlayer //an object that controls music playback. Apple provides this through the MediaPlayer framework
    
    
    func playSong(song: MPMediaItem) -> Void{
        //Start or resume playback.
        let collection = MPMediaItemCollection(items: [song])//MPMediaItemCollection(items: [songA, songB, songC])
        player.setQueue(with: collection) //setQueue() tells the player which song to play. //Once the queue is configured, the player remembers it.
        player.play()
    }
    func pauseSong(){
        //Temporarily pauses playback
        player.pause()
    }

    
}
