import SwiftUI

struct PostSignInRootView: View {
    @AppStorage("hasSeenWelcome") private var hasSeenWelcome = false

    var body: some View {
        Group {
            if hasSeenWelcome {
                ContentView()
            } else {
                WelcomeView {
                    withAnimation(.easeInOut(duration: 0.25)) {
                        hasSeenWelcome = true
                    }
                }
            }
        }
    }
}

#Preview {
    PostSignInRootView()
}
