//
//  MainViewModel.swift
//  WeatherAppDemo
//
//  Created by Jamie-Rhys Edwards on 11/12/2026.
//

import SwiftCrossUI

extension MainView {
    enum Actions: Equatable {
        
    }
    
    struct ViewState {
        var searchText = "This is searchable text - eventually"
    }
    
    class ViewModel: ObservableObject {
    // MARK: - Properties
        
        @Published var state = ViewState()
        
    // MARK: - Initialisation
        
        
        
    // MARK: - Functions
        
        
        
    // MARK: - On Tap Handlers
    }
}
