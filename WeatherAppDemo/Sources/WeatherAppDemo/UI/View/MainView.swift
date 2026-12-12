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
    
// MARK: - Initialisation
    
    init(state: Binding<MainView.ViewState>) {
        self._state = state
    }
    
// MARK: - Body
    
    var body: some View {
        HStack {
            VStack {
                Text(state.locationName)
            }
        }
    }
    
}
