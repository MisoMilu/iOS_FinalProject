//
//  MusicPlayer.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/11/28.
//

//3 uses: 1.// Set queue and start 2. // Continue current song 3. // Pause current song

import Foundation
import MediaPlayer

class MusicPlayer{
    
    let player = MPMusicPlayerController.applicationQueuePlayer //an object that controls music playback. Apple provides this through the MediaPlayer framework
    //My MusicPlayer uses Apple's MPMusicPlayerController, which provides:
    //player.currentPlaybackTime -> gives back the current seconds
    
    func playSong(song: MPMediaItem) -> Void{
       // playSong(song:) → Sets the song queue and starts playing (forces song to start from beginning)
        let collection = MPMediaItemCollection(items: [song])//MPMediaItemCollection(items: [songA, songB, songC])
        player.setQueue(with: collection) //setQueue() tells the player which song to play. //Once the queue is configured, the player remembers it.
        player.play()
    }
    func pauseSong(){
        //Temporarily pauses playback
        player.pause()
    }
    
    func resumeSong(){
        //Continues playing without replacing the queue.
        player.play()
    }

    
}
