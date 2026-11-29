import SwiftUI
import Playgrounds
// top-level view of app.
//right place to create our shared MusicPlayer instance
struct ContentView: View {
    let musicService = MusicService()
    
    // Create and own one shared MusicPlayer instance.
    // @StateObject preserves the same object across UI updates
    //Content view owns the object, other views shares it
    @StateObject private var musicPlayer = MusicPlayer()
    
    @State var started = false
    @State var permissionGranted = false
    
    var body: some View {
        
        if started {
            LibraryView(musicPlayer: musicPlayer) //pass in the musicPlayer into LibraryView
        }else if permissionGranted{
            VStack{
                Text("Permission Granted!")
                    .foregroundStyle(.green)
                Button("Get Started"){
                    // logic after pression button
                    started = true
                }
            }
        }else{ // 1st block to show 
            Button("Connect to Apple Music"){
                // Logic after pressing button
                // requestPermission is asynchronous, so I wrap it inside Task{} and put await keyword
                // await = Wait until this function finishes and returns its Boolean before continuing to the next line. -? PC will wait for user. no +4 each second
                Task{ // Task allows await functions
                    permissionGranted = await musicService.requestPermission()
                }
            }
        }
    }
}

#Preview {
    ContentView()
}

#Playground {
    _ = 1 + 2
}
