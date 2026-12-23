import SwiftUI

@main
struct PhysicsEngineApp: App {
    var body: some Scene {
        WindowGroup {
            GameView()
                .ignoresSafeArea()
                .background(Color(red: 0.04, green: 0.06, blue: 0.09))
                .statusBarHidden(true)
                .persistentSystemOverlays(.hidden)
        }
    }
}
