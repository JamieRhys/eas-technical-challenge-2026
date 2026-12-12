//
//  MainView.swift
//  WeatherAppDemo
//
//  Created by Jamie-Rhys Edwards on 11/12/2026.
//

import Foundation
import SwiftCrossUI

struct MainView: View {
// MARK: - Properties
    
    @Binding private var state: MainView.ViewState
    @Binding private var navigationPath: NavigationPath
    
    private let onAction: (MainView.Actions) -> Void
    
    private let backgroundColor: Color = .black
    private let borderColor: Color = .white
    private let borderWidth: CGFloat = 2
    private let cornerRadius: CGFloat = 4
    private let largeSpacing: Int = 16
    
// MARK: - Initialisation
    
    init(
        state: Binding<MainView.ViewState>,
        navigationPath: Binding<NavigationPath>,
        onAction: @escaping @MainActor (MainView.Actions) -> Void,
    ) {
        self._state = state
        self._navigationPath = navigationPath
        self.onAction = onAction
    }
    
// MARK: - Body
    
    var body: some View {
        NavigationStack(path: $navigationPath) {
            HStack() {
                locationSheet()
                VStack(alignment: .center) {
                    TextField(
                        "Search for city",
                        text: $state.searchText
                    )
                    .onSubmit { onAction(.onSearchSubmit) }
                    if state.errorMessageText != nil {
                        Text(state.errorMessageText ?? "Not Provided")
                        Spacer()
                    } else {
                        currentSheet()
                    }
                }
                Spacer()
            }
            .padding(largeSpacing)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(backgroundColor)
        }
    }
    
// MARK: - View Builders
    
    @ViewBuilder private func currentSheet() -> some View {
        AppSection {
            HStack {
                VStack(alignment: .leading) {
                    Text(state.currentTemperature)
                        .font(.system(size: 45))
                    Text(state.weatherString)
                    Text(state.windSpeed)
                }
                Spacer()
            }
            Spacer()
        }
    }
    
    @ViewBuilder private func locationSheet() -> some View {
        AppSection {
            Text(state.locationName)
                .font(.system(size: 60))
            Text(state.coords)
                .padding(.top, largeSpacing)
            Text(state.elevation)
            Text(state.timezone)
            Text(state.country)
        }
    }
    
}
