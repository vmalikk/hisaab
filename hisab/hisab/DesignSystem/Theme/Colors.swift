//
//  Colors.swift
//  hisab
//
//  Created by vikram on 12/19/25.
//

import SwiftUI

/// The "Electric Aurora" color palette
/// All UI colors must be derived from these tokens
extension Color {
    /// Almost black with a slight indigo tint - the base of space
    static let deepSpace = Color(hex: "050511")
    
    /// High energy cyan accent - used for primary actions and highlights
    static let plasmaCyan = Color(hex: "00F0FF")
    
    /// Alert/Action magenta - used for warnings and destructive actions
    static let nebulaMagenta = Color(hex: "FF0055")
    
    /// Pure white - reserved for text only
    static let starlightWhite = Color.white
    
    /// Translucent white for glass surfaces
    static let glassWhite = Color.white.opacity(0.1)
}
