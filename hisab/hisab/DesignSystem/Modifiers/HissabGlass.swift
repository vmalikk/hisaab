import SwiftUI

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
    func hissabGlass(cornerRadius: CGFloat = 24, opacity: CGFloat = 0.6) -> some View {
        modifier(HissabGlass(cornerRadius: cornerRadius, opacity: opacity))
    }
}
