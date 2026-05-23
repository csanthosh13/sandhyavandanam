import SwiftUI

@main
struct SandhyavandanamApp: App {
    @StateObject private var settings = UserSettings()
    
    var body: some Scene {
        WindowGroup {
            DashboardView()
                .environmentObject(settings)
                .preferredColorScheme(.dark) // Sandhyavandanam is styled around deep temple night colors
        }
    }
}
