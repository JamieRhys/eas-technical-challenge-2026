import SwiftCrossUI
import DefaultBackend

@main
struct WeatherAppDemoApp: App {
// MARK: - Properties
    
    private let openMeteo: OpenMeteo
    
    private let getLocationsUseCase: GetLocationsUseCaseProtocol
    private let getLocationCoordsUseCase: GetLocationCoordsUseCaseProtocol
    private let getWeatherUseCase: GetWeatherUseCaseProtocol
    
// MARK: - Initialisation
    
    init() {
        openMeteo = OpenMeteo()
        getLocationsUseCase = GetLocationsUseCase(openMeteo: openMeteo)
        getLocationCoordsUseCase = GetLocationCoordsUseCase()
        getWeatherUseCase = GetWeatherUseCase(openMeteo: openMeteo)
    }
    
// MARK: - Body
    
    var body: some Scene {
        WindowGroup("WeatherAppDemo") {
            MainScreen(
                getLocationsUseCase: getLocationsUseCase,
                getLocationCoordsUseCase: getLocationCoordsUseCase,
                getWeatherUseCase: getWeatherUseCase,
            )
        }
    }
}


