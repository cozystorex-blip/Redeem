import SwiftUI

struct EarnView: View {
    @ObservedObject var store: RewardsStore
    @State private var pulseID = UUID()

    var body: some View {
        ZStack {
            Color(.systemGroupedBackground).ignoresSafeArea()

            VStack(spacing: 16) {
                earnCard(title: "Daily Check-In", amount: 10)
                earnCard(title: "Watch Ad", amount: 20)
                Spacer()
            }
            .padding()
        }
        .navigationTitle("Earn")
        .navigationBarTitleDisplayMode(.inline)
    }

    @ViewBuilder
    private func earnCard(title: String, amount: Int) -> some View {
        Button {
            softHaptic()
            withAnimation(.spring(response: 0.35, dampingFraction: 0.6)) {
                pulseID = UUID()
            }
            withAnimation(.easeInOut(duration: 0.45)) {
                store.earn(amount)
            }
        } label: {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                    Text("+\(amount) pts")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: "plus.circle.fill")
                    .font(.title2)
                    .foregroundStyle(.blue)
            }
            .glassCard()
            .overlay(alignment: .center) {
                Circle()
                    .fill(.blue.opacity(0.18))
                    .frame(width: 30, height: 30)
                    .scaleEffect(pulseID == pulseID ? 1.4 : 0.2)
                    .opacity(0)
            }
        }
        .buttonStyle(.plain)
    }
}
