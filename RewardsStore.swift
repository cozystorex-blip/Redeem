import SwiftUI

final class RewardsStore: ObservableObject {
    @Published var points: Int = 1_240

    struct Reward: Identifiable {
        let id = UUID()
        let title: String
        let cost: Int
    }

    let rewards: [Reward] = [
        Reward(title: "$5 Gift Card", cost: 500),
        Reward(title: "$10 Gift Card", cost: 900),
        Reward(title: "$25 Gift Card", cost: 2_000)
    ]

    func earn(_ amount: Int) {
        points += amount
    }

    func canRedeem(_ reward: Reward) -> Bool {
        points >= reward.cost
    }

    func redeem(_ reward: Reward) -> Bool {
        guard canRedeem(reward) else { return false }
        points -= reward.cost
        return true
    }
}
