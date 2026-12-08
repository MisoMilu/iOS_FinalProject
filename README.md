# Song Player 🎵

## Project Overview

Song Player is an iOS music player built with SwiftUI that combines music listening with language learning. The app allows users to access their Apple Music library, play songs, and view lyrics in a customizable interface.

The main goal of this project is to help users enjoy music in different languages while understanding the meaning and pronunciation of the lyrics through furigana, romanization, and translation.

## Implemented Features

### Music Library
- Request permission to access the user's music library.
- Retrieve albums, playlists, and songs using Apple's MediaPlayer framework.
- Display album artwork and titles in a grid layout.
- Navigate to individual albums and view their songs.

### Music Playback
- Play, pause, and resume songs.
- Display the currently playing song and artist.
- Display playback progress and song duration.
- Allow users to adjust the current playback position using a slider.
- Share playback state across multiple SwiftUI views.

### Mini Player
- Display the currently playing song, artist, and album artwork.
- Allow users to play or pause music without opening the full player.
- Open the Lyrics Page without restarting the current song.
- Hide the Mini Player when the Lyrics Page is displayed.

### Lyrics Mode
- Retrieve synchronized lyrics using the LRCLIB API.
- Decode JSON responses.
- Parse LRC timestamps and separate individual lyric lines.
- Display lyrics in a scrollable interface.
- Show or hide playback controls by tapping the lyrics.
- Close the Lyrics Page using a custom downward arrow button.

## Features Currently in Development

### Language Detection
- Automatically identify the original language of a song using Apple's NaturalLanguage framework.
- Display language-specific lyric settings.

### Lyrics Translation
- Implemented a TranslationService using Apple's built-in Translation framework.
- Created a reusable LyricsTranslatedView.
- Developing LyricLineView to combine original and translated lyrics.
- Working on connecting translated lyrics to the Lyrics Page.
- Allow users to select their preferred translation language.
- Allow users to toggle translations on and off.

## Future Features

- Japanese furigana above kanji.
- Japanese romaji and Korean romanization.
- Language-dependent lyric settings.
- Synchronized lyric highlighting.
- Automatic lyric scrolling based on playback time.
- Customizable backgrounds for individual songs.
- Artwork Mode and Lyrics Mode.
- Recently played songs.
- Additional playback controls.

## Technologies and Frameworks

| Technology | Purpose |
|---|---|
| Swift | Primary programming language |
| SwiftUI | User interface and navigation |
| MediaPlayer | Music library access and playback |
| Combine | Shared observable playback state |
| LRCLIB API | Retrieve synchronized lyrics |
| JSONDecoder | Decode API responses |
| NaturalLanguage | Automatic language detection |
| Apple Translation | On-device lyrics translation |
| Yahoo! JAPAN Furigana API | Planned furigana and romaji generation |
| Figma | UI/UX design and prototyping |
| Git and GitHub | Version control |

## SwiftUI Concepts Used

- `@State`
- `@Binding`
- `@StateObject`
- `@ObservedObject`
- `@Published`
- `ObservableObject`
- `@Environment`
- `NavigationStack`
- `NavigationLink`
- `ForEach`
- `LazyVGrid`
- `ScrollView`
- `VStack`, `HStack`, and `ZStack`
- Reusable SwiftUI views
- Conditional rendering
- Asynchronous programming with `async/await`
- API requests and JSON decoding

## Project Architecture

The project separates data retrieval, music playback, data models, and user interface components to improve readability and maintainability.

### Services
- **MusicService:** Retrieves music library data.
- **MusicPlayer:** Manages music playback and shared playback state.
- **LyricService:** Retrieves lyrics from LRCLIB.
- **LanguageService:** Intended to detect the language of lyrics.
- **TranslationService:** Translates lyric lines using Apple Translation.

### Models and Data Processing
- **LyricsResponse:** Represents the decoded LRCLIB response.
- **LyricLine:** Stores a lyric line and its timestamp.
- **LyricsParser:** Converts synchronized lyrics into individual lyric line objects.

### Views
- **ContentView:** Handles initial app entry and music permissions.
- **LibraryView:** Displays the user's music library.
- **AlbumDetailPage:** Displays songs within an album.
- **MiniPlayerView:** Displays a compact music player.
- **LyricsPage:** Displays the lyrics interface.
- **PlayerControlsView:** Displays playback controls.
- **LyricsTranslatedView:** Displays translated lyrics.
- **LyricLineView:** Combines original and translated lyrics (in development).

## Challenges and Learning Experiences

Throughout this project, I have learned how to:

- Access the user's music library using Apple's frameworks.
- Share playback state between multiple SwiftUI views.
- Use bindings to communicate between parent and child views.
- Retrieve and decode data from an external API.
- Parse synchronized lyrics and timestamps.
- Handle asynchronous functions and errors.
- Manage navigation and full-screen presentations.
- Build reusable UI components.
- Separate application functionality from UI implementation.

One major challenge was maintaining consistent playback behavior when navigating between the music library, album details, Mini Player, and Lyrics Page. Another challenge was designing a flexible lyrics interface that can eventually support multiple languages and pronunciation systems.

## Screenshots and Demo

Screenshots and demonstration videos will be added as development progresses.

## Project Status

🚧 Currently in development.

This project is being developed as my iOS Bootcamp Final Project.<img width="359" height="782" alt="0525D6E3-922B-47C1-9859-54CB85E247DF_4_5005_c" src="https://github.com/user-attachments/assets/002878b9-94bc-4e1a-aef1-bb493cd45693" />

