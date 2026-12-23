//
//  MoreMenuView.swift
//  Final Project
//
//  Created by Samantha Chang on R 8/12/01.
//
import SwiftUI
import PhotosUI // Apple's photo picker framework


//By AI
struct MoreMenuView: View {
    //dont show previous menu
    
    @State private var showBackgroundMenu = false
    @State private var showPhotoPicker = false
    @State private var selectedPhoto: PhotosPickerItem? = nil
    // Controls whether the Lyrics Settings popup appears
    @State private var showLyricsSettings = false
    
    //modifies the parent's image when the user selects a photo
    @Binding var backgroundImage: UIImage?

    // Allows MoreMenuView to open the language settings popup
    @Binding var showLanguageSettings: Bool

    var body: some View {
        Menu {
            Button {
                showBackgroundMenu = true
            } label: {
                Label("Change Background", systemImage: "photo")
            }

            Button {
                print("Reset Background clicked")
            } label: {
                Label("Reset to Default Background",
                      systemImage: "arrow.counterclockwise")
            }
            .disabled(true)
            Button {
                print("Lyrics Settings clicked")
                showLyricsSettings = true
            } label: {
                Label("Lyrics Settings", systemImage: "line.3.horizontal")
            }

        } label: {
            // The three-dot button
            Image(systemName: "ellipsis")
                .font(.title2)
                .foregroundStyle(.primary)
                .frame(width: 50, height: 50)
                .background(.ultraThinMaterial)
                .clipShape(Circle())
        }
        .confirmationDialog(
            //confirmationDialog built-in SwiftUI view modifier that displays a popup asking the user to choose an action.
            "Change Background",
            isPresented: $showBackgroundMenu
        ) {
            Button("Take Photo") {

            }
            Button("Choose Photo") {
                showPhotoPicker = true
            }
            Button("Choose File") {
            }
        }
        .photosPicker(
                    isPresented: $showPhotoPicker,
                    selection: $selectedPhoto,
                    matching: .images)
        // NEW: Load the photo whenever the user selects one
        .onChange(of: selectedPhoto) {
            Task {//async
                if let data = try? await selectedPhoto?.loadTransferable(
                    type: Data.self
                ) {
                    backgroundImage = UIImage(data: data)

                    print("Photo loaded:", backgroundImage != nil)
                }
            }
        }
        .confirmationDialog(
            "Lyric display settings",
            isPresented: $showLyricsSettings
        ) {
            Button("Color") {
                // Color settings 
            }

            Button("Style") {
                // Style settings
            }

            Button("Translate") {
                // Translation settings
                showLanguageSettings = true
            }
        }
    }
}
