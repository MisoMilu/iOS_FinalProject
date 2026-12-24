import SwiftUI
import SwiftData // Apple's persistent storage framework

@main struct MyApp: App {  //    Marks the starting point of your application
    //entrypoint of App
    var body: some Scene { //Defines the overall application
        WindowGroup {
            MecabTestView()

        }
        // Configure storage for CachedTranslation objects
        .modelContainer(for: CachedTranslation.self)
        //By attaching the model container here, all descendant views can access the same database through the SwiftUI environment
    }
}
