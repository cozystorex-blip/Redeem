import SwiftUI
import UIKit

struct GlassCard: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .fill(.ultraThinMaterial)
                    .overlay(
                        RoundedRectangle(cornerRadius: 22, style: .continuous)
                            .stroke(.white.opacity(0.25), lineWidth: 1)
                    )
            )
            .shadow(color: .black.opacity(0.08), radius: 20, x: 0, y: 10)
    }
}

extension View {
    func glassCard() -> some View {
        modifier(GlassCard())
    }

    func softHaptic() {
        let generator = UIImpactFeedbackGenerator(style: .soft)
        generator.impactOccurred()
    }
}

struct ConfettiView: View {
    @State private var animate = false

    var body: some View {
        ZStack {
            ForEach(0..<22, id: \.self) { index in
                Circle()
                    .fill([Color.pink, .blue, .yellow, .green, .purple][index % 5])
                    .frame(width: CGFloat.random(in: 5...10), height: CGFloat.random(in: 5...10))
                    .offset(
                        x: animate ? CGFloat.random(in: -140...140) : 0,
                        y: animate ? CGFloat.random(in: -220...220) : 0
                    )
                    .opacity(animate ? 0 : 1)
                    .animation(.easeOut(duration: 0.9).delay(Double(index) * 0.015), value: animate)
            }
        }
        .onAppear { animate = true }
    }
}
