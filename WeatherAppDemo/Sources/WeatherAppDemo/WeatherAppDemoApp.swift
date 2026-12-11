import SwiftCrossUI
import DefaultBackend

@main
struct WeatherAppDemoApp: App {
    init() {
        _ = Task {
            await TestOpenMeteo()
        }
    }
    
    var body: some Scene {
        WindowGroup("WeatherAppDemo") {
            MainScreen()
        }
    }
}


