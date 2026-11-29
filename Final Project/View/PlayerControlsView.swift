//
//  PlayerControlsView.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/11/28.
//
import SwiftUI
import MediaPlayer

struct PlayerControlsView: View {
    
    
    // Use the SAME MusicPlayer as LyricsPage
    //OLD WAY:
    //let musicPlayer: MusicPlayer
    //@State var isPlaying: Bool = true
    
    // NEW WAY: Observe changes to the shared MusicPlayer
    @ObservedObject var musicPlayer: MusicPlayer
    
    @State private var currentTime: Double = 0
    @State private var song_length: Double = 0
    @State private var isDraggingSlider: Bool = false
    
    
    var body: some View {
        VStack(spacing: 30) {
            
            // Song progress bar
            if song_length > 0 { // A second later, .task will update song_length
                Slider(
                    // Connect the slider to currentTime using @State's binding
                    // Dragging the slider changes currentTime
                    value: $currentTime,
                    // Minimum = 0 seconds
                    // Maximum = the song's total duration
                    in: 0...song_length,
                    // Called when the user starts or finishes dragging
                    onEditingChanged: { editing in
                        // editing is a a property in Slider, its a Bool
                        // true  = user started dragging slider
                        // false = user finished dragging slider
                        print(editing)
                        isDraggingSlider = editing
                        // Seek only after the user releases the slider
                        if !isDraggingSlider {
                            // Move the actual song to the slider's selected time
                            musicPlayer.player.currentPlaybackTime = currentTime
                        }
                    }
                )
                
                // Time labels below the slider
                let minutes = Int(currentTime / 60)
                let seconds = Int(currentTime.truncatingRemainder(dividingBy: 60))
                let remainingTime = max(song_length - currentTime, 0)
                let remainingMinutes = Int(remainingTime / 60)
                let remainingSeconds = Int(remainingTime.truncatingRemainder(dividingBy: 60))
                
                HStack {
                    Text("\(minutes):\(String(format: "%02d", seconds))")
                    Spacer()
                    Text("-\(remainingMinutes):\(String(format: "%02d", remainingSeconds))")
                }
            }
            
            //Slider is a child, seperate  view,it needs $ to read the value of parent view. you also need$  when user can change the value
            
            // Playback buttons
            HStack(spacing: 60) {
                Image(systemName: "backward.end.fill")
                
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
                
                
                Image(systemName: "forward.end.fill")
            }
            .font(.system(size: 28))
            
            
            // Volume slider (placeholder)
            HStack {
                Image(systemName: "speaker.fill")
                Slider(value: .constant(0.5))
                Image(systemName: "speaker.wave.3.fill")
            }
        }
        .padding()
        .task{
            //Repeatedly reads the song's playback time to update the slider
            //Reads the current song time value Every second.
            while !Task.isCancelled{
                //1. Reads the song length(duration) of the current song
                //put in the while loop in case user switches song
                song_length = musicPlayer.player.nowPlayingItem?.playbackDuration ?? 0
                
                //while the task is not cancelled. isCancelled is a built in Boolean
                //2.  read current time from the player
                //// Music player → SwiftUI
                // Only update currentTime when the slider is NOT being dragged
                if !isDraggingSlider{
                    currentTime = musicPlayer.player.currentPlaybackTime
                }
                
                
                //3. sleep pauses the excution of a line. await allows that "pausing"
                //Combining with while - allow the Task in the while loop to run every 1 sec
                print("Current playback time:", currentTime)
                try? await Task.sleep(for: .seconds(1))
                //Temporarily stop updating currentTime from the music player, then seek to the selected position when the user finishes dragging.
                
            }
            
        }
    }
}
    
//#Preview {
    // Provide a dummy MusicPlayer for preview purposes
 //   PlayerControlsView(musicPlayer: MusicPlayer())
//}
