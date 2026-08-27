import SwiftUI
import FirebaseCore

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        FirebaseApp.configure()
        return true
    }
}

@main
struct Crochet_TrackerApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate

    init() {
        #if DEBUG
        if ProcessInfo.processInfo.arguments.contains("-resetWelcome") {
            UserDefaults.standard.removeObject(forKey: "hasSeenWelcome")
        }
        #endif
    }

    var body: some Scene {
        WindowGroup {
            // Current project does not yet contain the sign-in screen.
            // When authentication is added, show PostSignInRootView()
            // immediately after a successful sign-in.
            PostSignInRootView()
        }
    }
}
