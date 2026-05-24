import SwiftUI

struct RootView: View {
    @StateObject private var store = RewardsStore()

    var body: some View {
        NavigationStack {
            HomeView(store: store)
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .earn:
                        EarnView(store: store)
                    case .redeem:
                        RedeemView(store: store)
                    }
                }
        }
    }
}

enum Route: Hashable {
    case earn
    case redeem
}
