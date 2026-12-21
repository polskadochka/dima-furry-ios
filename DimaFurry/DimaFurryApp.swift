import SwiftUI
@main struct DimaFurryApp: App {
 var body: some Scene {
  WindowGroup { GameView().statusBarHidden(true).ignoresSafeArea().preferredColorScheme(.dark) }
 }
}