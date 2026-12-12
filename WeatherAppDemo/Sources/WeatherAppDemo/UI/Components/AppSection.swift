//
//  AppSection.swift
//  WeatherAppDemo
//
//  Created by Jamie-Rhys Edwards on 12/12/2026.
//

import Foundation
import SwiftCrossUI

struct AppSection<Content: View>: View {
// MARK: - Properties
    
    private let borderColor: Color = .white
    private let cornerRadius: CGFloat = 4
    private let content: Content
    
// MARK: - Initialisation
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
// MARK: - Body
    
    var body: some View {
        VStack(alignment: .leading) {
            content
        }
        .padding()
        .overlay {
            RoundedRectangle(cornerRadius: cornerRadius)
                .stroke(borderColor)
        }
    }
    
}
