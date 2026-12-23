//
//  LyricsPage.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/11/28.
//

import SwiftUI
import MediaPlayer
import Translation
import NaturalLanguage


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
    
    //Lets user to press Button down and hide Lyrics Pages using Dismiss()
    @Environment(\.dismiss) private var dismiss
    
    // Create a TranslationService object to access translateLyrics()
    let translationService = TranslationService() //Organizes the translation process for your lyrics
    
    // Stores the translated lyrics and updates the UI when they change
    @State private var translatedLyrics: [String] = []
    
    //Store the source and target language configuration
    @State private var translationConfiguration:
        TranslationSession.Configuration? = nil // from Translation class! (performs actual translation) tells apple which language to which language
    
    //Owns the image and displays it as the background
    @State private var backgroundImage: UIImage? = nil
    
    // Controls the visibility of the language settings popup (because parents are responsible for it)
    @State private var showLanguageSettings = false
    
    // Controls whether translated lyrics are displayed
    @State private var showTranslation = true
    
    // Tracks whether translation is currently in progress
    @State private var isTranslating = false
    
    // Detect the language of the original lyrics
    let languageService = LanguageService()
    
    // Stores the automatically detected language of the song
    @State private var detectedLanguage: NLLanguage? = nil
    
    // Stores the user's preferred translation language
    // English is the default for now
    @State private var targetLanguage: NLLanguage = .english
    
    var body: some View { // align each view to the left
       // let lyrics = song.lyrics ?? "" // Get song lyrics; use an empty string if nil
        ZStack(alignment: .bottom){
          
            ScrollView{
                //Show lyrics
                VStack(alignment: .center, spacing: 28) {
                    Text(song.title ?? "Unknown Song")
                    //OLD WAY: Text(lyricText)//conver lyricText from String to a view here
                    
                    // NEW: Show loading indicator while translating
                       if isTranslating && showTranslation {
                           ProgressView("Translating lyrics...")
                               .font(.caption)
                               .foregroundStyle(.secondary)
                       }
                    
                    // NEW WAY: Display each parsed lyric line separately
                    ForEach(lyricLines.indices, id: \.self) { index in
                        LyricLineView(
                            originalText: lyricLines[index].text,
                            //check whether the translation is avaliable
                            translatedText: translatedLyrics.indices.contains(index) && showTranslation
                            ? translatedLyrics[index]
                            : ""
                        )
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
                            .frame(width: 50, height: 50)
                            .contentShape(Rectangle())
                    }
                    //show at the left side
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.leading, 20)
                    .padding(.top, 10)
                    Spacer()

                    // Playback controls at the bottom
                    PlayerControlsView(musicPlayer: musicPlayer)
                }
            }
        
            
        } //outer ZStack
        // Place the menu at the top-right corner
        // Top-right three-dot menu
        .overlay(alignment: .topTrailing) {
            if showControls {
                MoreMenuView(backgroundImage: $backgroundImage, showLanguageSettings: $showLanguageSettings)
                    .padding(.trailing, 20)
                    .padding(.top, 10)

            }
        }
        // Centered language settings popup
        .overlay(alignment: .center) {
            if showLanguageSettings {
                LanguageSettingsView(
                    showLanguageSettings: $showLanguageSettings, // Connect data to the languageSettingsView File
                    showTranslation: $showTranslation
                )
            }
        }
        //.background() places something behind the existing view
        .background {
            if let backgroundImage = backgroundImage {
                //gemonetry reader : read the available width and height of a view.
                GeometryReader { geometry in
                    Image(uiImage: backgroundImage)
                        .resizable()
                        .scaledToFill()
                        .frame(
                            width: geometry.size.width,
                            height: geometry.size.height
                        )
                        .clipped()
                }
                .ignoresSafeArea()
                .allowsHitTesting(false)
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
        .onDisappear{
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

                // 1. Convert the synchronized lyrics string into an array of LyricLine
                lyricLines = parser.parse(lyrics: lyricText)
                
                // 2. Combine the parsed lyrics into one string without timestamps
                var originalText: String = ""

                for line in lyricLines {
                    originalText += line.text + "\n"
                }

                // 3. Detect the original language
                detectedLanguage = languageService.detectLanguage(
                    lyrics: originalText
                )

                print("Detected language:", detectedLanguage as Any)

                // 4. Configure translation
                // Only configure translation if a language was detected and the original language differs from the target language
                if let language = detectedLanguage,
                   language != targetLanguage {

                    translationConfiguration = TranslationSession.Configuration(
                        source: Locale.Language(identifier: language.rawValue),
                        target: Locale.Language(identifier: targetLanguage.rawValue)
                    )
                } else {
                    // No translation needed or language detection failed
                    translationConfiguration = nil
                    translatedLyrics = []
                }
            }
            catch{
                //Because lyricsText is marked with @State, SwiftUI knows its value changed and updates the existing Text(lyricsText) view.
                lyricText = "Failed to load lyrics"
            }
        }
        .translationTask(translationConfiguration) { session in
            //put in Task cause its aysnc func
            //prepare original lyrics for input
            //extracted orginal text in a new array.
               var originalLyrics: [String] = []

          //  for line in lyricLines {
         //       originalLyrics.append(line.text)
          //  }
           //call translate lyrics  :)
        // when call a async throws function -> start with try await
            print("1. Translation task started")

            for line in lyricLines{
                
                originalLyrics.append(line.text)
            }
            isTranslating = true // Show loading indicator

            do {
                translatedLyrics = try await translationService.translateLyrics(
                    lyrics:  originalLyrics,
                    session: session
                )

                print("Translated lyrics:", translatedLyrics)

            } catch {
                print("Translation failed:", error)
            }
            isTranslating = false // Hide loading indicator
        }
    }
}

//#Preview {
 //   LyricsPage()
//}
