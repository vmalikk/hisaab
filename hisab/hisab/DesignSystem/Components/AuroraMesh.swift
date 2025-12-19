import SwiftUI

struct AuroraMesh: View {
    var body: some View {
        // Use this for the ZStack background
        MeshGradient(
            width: 3, 
            height: 3, 
            points: [
                .init(0, 0), .init(0.5, 0), .init(1, 0),
                .init(0, 0.5), .init(0.5, 0.5), .init(1, 0.5),
                .init(0, 1), .init(0.5, 1), .init(1, 1)
            ], 
            colors: [
                Color(hex: "050511"), Color(hex: "1A0B2E"), Color(hex: "050511"),
                Color(hex: "2B0055"), Color(hex: "00F0FF").opacity(0.3), Color(hex: "4A00E0"),
                Color(hex: "050511"), Color(hex: "00F0FF").opacity(0.1), Color(hex: "050511")
            ]
        )
        .ignoresSafeArea()
    }
}
