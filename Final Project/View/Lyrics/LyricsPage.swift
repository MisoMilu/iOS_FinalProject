//
//  LyricsPage.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/11/28.
//

import SwiftUI
import MediaPlayer
import Translation
import NaturalLanguage //language identifier
import SwiftData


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
    
    // Access the shared SwiftData context
    // Allows us to save, retrieve, update and delete cached data
    @Environment(\.modelContext) private var modelContext
    
    // Create a TranslationService object to access translateLyrics()
    let translationService = TranslationService() //Organizes the translation process for your lyrics
    
    // Responsible for saving and retrieving translated lyrics
    let cacheService = TranslationCacheService()
    
    // Stores the translated lyrics and updates the UI when they change
    @State private var translatedLyrics: [String] = []
    
    //Store the source and target language configuration
    @State private var translationConfiguration:
        TranslationSession.Configuration? = nil // from Translation class! (performs actual translation) tells apple which language to which language
    
    //Owns the image and displays it as the background
    @State private var backgroundImage: UIImage? = nil
    
    // Controls the visibility of the language settings popup (because parents are responsible for it)
    @State private var showLanguageSettings = false
    
    // Tracks whether translation is currently in progress
    @State private var isTranslating = false
    
    // Detect the language of the original lyrics
    let languageService = LanguageService()
    
    // Stores the automatically detected language of the song
    @State private var detectedLanguage: NLLanguage? = nil
    
    // Stores the user's preferred translation language
    // English is the default for now
    @State private var targetLanguage: NLLanguage = .english
    
    // Prevent playback from restarting when returning from settings
    @State private var hasStartedPlayback = false
    
    // Coordinates language-specific reading generation
    let readingService = ReadingService()

    // Stores pronunciation information for each lyric line
    @State private var lyricReadings: [LyricReading] = []
    
    // Stores shared lyric display preferences for all languages
    @State private var displaySettings = LyricsDisplaySettings()

    // Update the translation configuration
    // whenever the target language changes
    private func updateTranslationConfiguration() {

        // Remove the previous translations
        translatedLyrics = []

        // Only translate if the original and target
        // languages are different
        if let language = detectedLanguage,
           language != targetLanguage,
           !lyricLines.isEmpty {
            // Prepare original lyric lines for comparison
            var originalLyrics: [String] = []

            for line in lyricLines {
                originalLyrics.append(line.text)
            }
            
            // Check whether this translation is already saved
            do {
                if let cached = try cacheService.getCachedTranslation(
                    songID: String(song.persistentID),
                    sourceLanguage: language.rawValue,
                    targetLanguage: targetLanguage.rawValue,
                    context: modelContext
                ),
                cached.originalLyrics == originalLyrics,
                cached.translatedLyrics.count == originalLyrics.count {

                    // Use the saved translation
                    translatedLyrics = cached.translatedLyrics

                    // No new translation is needed
                    translationConfiguration = nil
                    isTranslating = false

                    print("Cache hit! Using saved translation.")

                    return
                }
            } catch {
                print("Cache lookup failed:", error)
            }
            translationConfiguration = TranslationSession.Configuration(
                source: Locale.Language(identifier: language.rawValue),
                target: Locale.Language(identifier: targetLanguage.rawValue)
            )

        } else {
            translationConfiguration = nil
            isTranslating = false
        }
    }
    
    // Save a translation and handle database errors
    private func cacheTranslation(_ translation: CachedTranslation) {
        do {
            try cacheService.saveTranslation(
                translation: translation,
                context: modelContext
            )

            print("Translation successfully cached!")

        } catch {
            print("Caching failed:", error)
        }
    }
    
    var body: some View { // align each view to the left
       // let lyrics = song.lyrics ?? "" // Get song lyrics; use an empty string if nil
        ZStack(alignment: .bottom){
          
            ScrollView{
                //Show lyrics
                VStack(alignment: .center, spacing: 28) {
                    Text(song.title ?? "Unknown Song")
                    //OLD WAY: Text(lyricText)//conver lyricText from String to a view here
                    
                    // NEW: Show loading indicator while translating
                    if isTranslating && displaySettings.showTranslation {
                           ProgressView("Translating lyrics...")
                               .font(.caption)
                               .foregroundStyle(.secondary)
                       }
                    
                    // Display the lyrics using a separate reusable content view
                    // Display lyrics using a separate reusable content view
                    LyricsContentView(
                        lyricLines: lyricLines,
                        translatedLyrics: translatedLyrics,
                        lyricReadings: lyricReadings,
                        settings: displaySettings
                    )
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
        // Full-screen language settings
        .overlay(alignment: .center) {
            if showLanguageSettings {

                NavigationStack { // NEW
                    LanguageSettingsView(
                        showLanguageSettings: $showLanguageSettings,
                        displaySettings: $displaySettings,
                        detectedLanguage: detectedLanguage,
                        targetLanguage: $targetLanguage
                    )
                } // NEW: Close NavigationStack

                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color(uiColor: .systemBackground))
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
        .onAppear {
            print("LyricsPage appeared!")
            print("Lyrics:", song.lyrics as Any)

            // Tell LibraryView that LyricsPage is now open
            isLyricsPageOpen = true
            // Debug playback conditions
                print("shouldRestartSong:", shouldRestartSong)
                print("hasStartedPlayback:", hasStartedPlayback)


            // Only restart if requested AND playback hasn't
            // already been started by this view
            if shouldRestartSong && !hasStartedPlayback {
                print("Calling playSong()") // Debugging
                musicPlayer.playSong(song: song)
                hasStartedPlayback = true // NEW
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
                // Temporarily test Hiragana generation
                   let service = FuriganaService()

                   for word in ["猫", "学校", "先生", "食べる"] {
                       let romaji = service.getRomaji(text: word)
                       let hiragana = service.getHiragana(from: romaji)

                       print(word, "→", romaji, "→", hiragana ?? "Failed")
                   }
                // 1. Fetch lyrics
                let response = try await lyricService.fetchLyrics(// call fetchLyrics() from the API
                trackName: song.title ?? "",
                artistName: song.artist ?? ""
                )
                // Store the raw lyrics string (big chunch of String)
                lyricText = response.syncedLyrics ?? "No lyrics avaliable"
                
                // 2. Parse lyrics
                // Create an instance of our lyrics parser
                let parser = LyricsParser()
                lyricLines = parser.parse(lyrics: lyricText)
                
                //3  Combine parsed text without timestamps
                var originalText: String = ""

                for line in lyricLines {
                    originalText += line.text + "\n"
                }

                // 4. Detect language
                detectedLanguage = languageService.detectLanguage(
                    lyrics: originalText
                )
                print("Detected language:", detectedLanguage as Any)
                
                // 5. NEW: Generate pronunciation information
                        lyricReadings = []

                        for line in lyricLines {
                            let reading = readingService.getReading(
                                text: line.text,
                                language: detectedLanguage
                            )

                            lyricReadings.append(reading)
                        }
                print("Reading test:", lyricReadings.first?.romanization as Any)

                // 6. Configure translation
                updateTranslationConfiguration()
            }
            catch{
                //Because lyricsText is marked with @State, SwiftUI knows its value changed and updates the existing Text(lyricsText) view.
                lyricText = "Failed to load lyrics"
            }
        }
        .onChange(of: targetLanguage) {
            // use .onChange() because we want to translate the lyrics again whenever the target language changes, without restarting the song
            
            // Request translation in the newly selected language
                updateTranslationConfiguration()
        }
        .translationTask(translationConfiguration) { session in
            //put in Task cause its aysnc func
            //prepare original lyrics for input
            //extracted orginal text in a new array.
               var originalLyrics: [String] = []
            
            // Identify the current song
            let songID = String(song.persistentID)

            // Remember the languages used for this translation request
            // Make sure the original language was successfully detected
            guard let sourceLanguageCode = detectedLanguage?.rawValue else {
                return
            }
        
            let targetLanguageCode = targetLanguage.rawValue
            //language represents the language itself, while language.rawValue retrieves its associated string.Ex: "japanese" == "jp"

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
                
                let result = try await translationService.translateLyrics(
                    lyrics: originalLyrics,
                    session: session
                )

            // Only use the result if the request is still current
                if !Task.isCancelled &&
                    targetLanguage.rawValue == targetLanguageCode {
                    translatedLyrics = result
                       // Create a cache object after translation succeeds
                    let cachedTranslation = CachedTranslation(
                        songID: songID,
                        sourceLanguage: sourceLanguageCode,
                        targetLanguage: targetLanguageCode,
                        originalLyrics: originalLyrics,
                        translatedLyrics: result
                    )
                    cacheTranslation(cachedTranslation)
                }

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
