//
//  Typography.swift
//  hisab
//
//  Created by vikram on 12/19/25.
//

import SwiftUI

/// The "Oxygen" typography scale
/// Defines all text styles used throughout the app
extension Font {
    /// 48pt, Thin, -1.0 tracking - Hero Balances
    static let hissabDisplay: Font = .system(size: 48, weight: .thin, design: .rounded)
    
    /// 24pt, Light, -0.5 tracking - Section Titles
    static let hissabHeader: Font = .system(size: 24, weight: .light, design: .rounded)
    
    /// 16pt, Regular, 0 tracking - Transaction Rows
    static let hissabBody: Font = .system(size: 16, weight: .regular, design: .rounded)
    
    /// 12pt, Medium, +1.0 tracking - Metadata (rendered uppercase)
    static let hissabCaption: Font = .system(size: 12, weight: .medium, design: .rounded)
}

extension View {
    /// Applies display text style (48pt, thin)
    func displayText() -> some View {
        self.font(.hissabDisplay)
            .tracking(-1.0)
    }
    
    /// Applies header text style (24pt, light)
    func headerText() -> some View {
        self.font(.hissabHeader)
            .tracking(-0.5)
    }
    
    /// Applies body text style (16pt, regular)
    func bodyText() -> some View {
        self.font(.hissabBody)
    }
    
    /// Applies caption text style (12pt, medium, uppercase)
    func captionText() -> some View {
        self.font(.hissabCaption)
            .tracking(1.0)
            .textCase(.uppercase)
    }
}
