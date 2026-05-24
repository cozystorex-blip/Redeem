import SwiftUI

struct RedeemView: View {
    @ObservedObject var store: RewardsStore

    @State private var selectedReward: RewardsStore.Reward?
    @State private var showConfirm = false
    @State private var showConfetti = false
    @State private var showSuccess = false

    var body: some View {
        ZStack {
            Color(.systemGroupedBackground).ignoresSafeArea()

            ScrollView {
                VStack(spacing: 14) {
                    ForEach(store.rewards) { reward in
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(reward.title)
                                    .font(.headline)
                                Text("\(reward.cost) pts")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Button("Redeem") {
                                softHaptic()
                                selectedReward = reward
                                showConfirm = true
                            }
                            .buttonStyle(.borderedProminent)
                            .disabled(!store.canRedeem(reward))
                        }
                        .glassCard()
                    }
                }
                .padding()
            }

            if showConfetti {
                ConfettiView()
                    .transition(.opacity)
                    .allowsHitTesting(false)
            }
        }
        .navigationTitle("Redeem")
        .navigationBarTitleDisplayMode(.inline)
        .confirmationDialog("Confirm Redemption", isPresented: $showConfirm, presenting: selectedReward) { reward in
            Button("Redeem \(reward.title)") {
                if store.redeem(reward) {
                    softHaptic()
                    withAnimation { showConfetti = true }
                    showSuccess = true
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                        withAnimation { showConfetti = false }
                    }
                }
            }
            Button("Cancel", role: .cancel) {}
        } message: { reward in
            Text("Redeem for \(reward.cost) points?")
        }
        .alert("Success", isPresented: $showSuccess) {
            Button("Done", role: .cancel) {}
        } message: {
            Text("Reward redeemed successfully.")
        }
    }
}
