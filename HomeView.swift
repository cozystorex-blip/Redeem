import SwiftUI

struct HomeView: View {
    @ObservedObject var store: RewardsStore
    @State private var glow = false

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(.systemBackground), Color(.systemGray6)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            VStack(spacing: 24) {
                Spacer()

                VStack(spacing: 10) {
                    Text("\(store.points)")
                        .contentTransition(.numericText())
                        .font(.system(size: 58, weight: .bold, design: .rounded))
                        .foregroundStyle(.primary)

                    Text("Points")
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(.secondary)

                    Text("Your Rewards")
                        .font(.headline)
                        .foregroundStyle(.secondary)
                }
                .padding(.vertical, 40)
                .padding(.horizontal, 50)
                .background(
                    RoundedRectangle(cornerRadius: 30, style: .continuous)
                        .fill(.ultraThinMaterial)
                        .overlay(
                            RoundedRectangle(cornerRadius: 30, style: .continuous)
                                .stroke(.white.opacity(0.35), lineWidth: 1)
                        )
                )
                .shadow(color: .blue.opacity(glow ? 0.36 : 0.16), radius: glow ? 34 : 16, x: 0, y: 0)
                .animation(.easeInOut(duration: 2).repeatForever(autoreverses: true), value: glow)

                Spacer()

                NavigationLink(value: Route.earn) {
                    Text("Earn Points")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(.blue.gradient, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                }
                .simultaneousGesture(TapGesture().onEnded { softHaptic() })

                NavigationLink(value: Route.redeem) {
                    Text("Redeem")
                        .font(.headline)
                        .foregroundStyle(.primary)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .stroke(.white.opacity(0.25), lineWidth: 1)
                        )
                }
                .simultaneousGesture(TapGesture().onEnded { softHaptic() })
            }
            .padding(24)
        }
        .navigationBarBackButtonHidden(true)
        .onAppear { glow = true }
    }
}
