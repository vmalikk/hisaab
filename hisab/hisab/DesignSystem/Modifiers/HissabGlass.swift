//
//  HissabGlass.swift
//  hisab
//
//  Created by vikram on 12/19/25.
//

import SwiftUI

/// The signature "Liquid Glass" material effect for all UI elements
/// Implements the frosted, refractive aesthetic with cyan glow
struct HissabGlass: ViewModifier {
    var cornerRadius: CGFloat = 24
    var opacity: CGFloat = 0.6
    
    func body(content: Content) -> some View {
        content
            .background(
                // The "Frosted" Layer
                Rectangle()
                    .fill(.ultraThinMaterial)
                    .opacity(opacity)
            )
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            .overlay(
                // The "Refractive" Edge
                RoundedRectangle(cornerRadius: cornerRadius)
                    .strokeBorder(
                        LinearGradient(
                            stops: [
                                .init(color: .white.opacity(0.6), location: 0),
                                .init(color: .white.opacity(0.1), location: 0.5),
                                .init(color: .white.opacity(0.05), location: 1)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1
                    )
                    .blendMode(.overlay)
            )
            .shadow(
                color: Color(hex: "00F0FF").opacity(0.1), // Cyan glow
                radius: 20, x: 0, y: 10
            )
    }
}

extension View {
    /// Applies the Hissab Glass material effect
    /// - Parameters:
    ///   - cornerRadius: The corner radius of the glass panel (default: 24)
    ///   - opacity: The opacity of the frosted material (default: 0.6)
    /// - Returns: A view with the glass effect applied
    func hissabGlass(cornerRadius: CGFloat = 24, opacity: CGFloat = 0.6) -> some View {
        modifier(HissabGlass(cornerRadius: cornerRadius, opacity: opacity))
    }
}

#Preview {
    ZStack {
        AuroraMesh()
        
        VStack(spacing: 20) {
            Text("Hissab Glass Effect")
                .font(.system(size: 24, weight: .light, design: .rounded))
                .foregroundColor(.white)
                .padding()
                .hissabGlass()
            
            VStack(alignment: .leading, spacing: 12) {
                Text("Dashboard")
                    .font(.system(size: 16, weight: .medium))
                Text("Your balance: $420.69")
                    .font(.system(size: 14))
            }
            .foregroundColor(.white)
            .frame(width: 200)
            .padding()
            .hissabGlass(cornerRadius: 16)
        }
        .padding()
    }
}
