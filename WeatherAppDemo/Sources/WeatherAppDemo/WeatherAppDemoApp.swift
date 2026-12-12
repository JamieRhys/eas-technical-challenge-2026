import SwiftCrossUI
import DefaultBackend

@main
struct WeatherAppDemoApp: App {
// MARK: - Properties
    
    private let openMeteo: OpenMeteo
    
    private let getLocationsUseCase: GetLocationsUseCaseProtocol
    private let getLocationCoordsUseCase: GetLocationCoordsUseCaseProtocol
    
// MARK: - Initialisation
    
    init() {
        openMeteo = OpenMeteo()
        getLocationsUseCase = GetLocationsUseCase(openMeteo: openMeteo)
        getLocationCoordsUseCase = GetLocationCoordsUseCase()
        
        _ = Task {
            await TestOpenMeteo()
        }
    }
    
// MARK: - Body
    
    var body: some Scene {
        WindowGroup("WeatherAppDemo") {
            MainScreen(
                getLocationsUseCase: getLocationsUseCase,
                getLocationCoordsUseCase: getLocationCoordsUseCase,
            )
        }
    }
}


