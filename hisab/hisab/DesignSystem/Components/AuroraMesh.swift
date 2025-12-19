//
//  AuroraMesh.swift
//  hisab
//
//  Created by vikram on 12/19/25.
//

import SwiftUI

/// The "Electric Aurora" animated background using MeshGradient
/// This creates the signature "Liquid Glass" aesthetic for Hissab
struct AuroraMesh: View {
    @State private var animationPhase: CGFloat = 0
    
    var body: some View {
        TimelineView(.animation(minimumInterval: 1/60)) { context in
            MeshGradient(
                width: 3,
                height: 3,
                points: animatedPoints(date: context.date),
                colors: [
                    Color(hex: "050511"), Color(hex: "1A0B2E"), Color(hex: "050511"),
                    Color(hex: "2B0055"), Color(hex: "00F0FF").opacity(0.3), Color(hex: "4A00E0"),
                    Color(hex: "050511"), Color(hex: "00F0FF").opacity(0.1), Color(hex: "050511")
                ]
            )
            .ignoresSafeArea()
        }
    }
    
    /// Generates animated control points for the mesh gradient
    /// Creates a slow, organic "plasma" movement effect
    private func animatedPoints(date: Date) -> [SIMD2<Float>] {
        let time = date.timeIntervalSinceReferenceDate
        let speed: Double = 0.3 // Slow, ambient movement
        
        return [
            .init(0, 0),
            .init(0.5 + sin(time * speed) * 0.1, 0),
            .init(1, 0),
            
            .init(0, 0.5 + cos(time * speed * 0.8) * 0.1),
            .init(0.5 + sin(time * speed * 1.2) * 0.15, 0.5 + cos(time * speed) * 0.15),
            .init(1, 0.5 + sin(time * speed * 0.9) * 0.1),
            
            .init(0, 1),
            .init(0.5 + cos(time * speed * 1.1) * 0.1, 1),
            .init(1, 1)
        ]
    }
}

#Preview {
    AuroraMesh()
}
