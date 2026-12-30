public import Chargebee_Calls_1

extension Chargebee.Path {
    public struct OmnichannelSubscriptionItem: Sendable {
        package let contract: ChargebeeContracts.API
        package let omnichannelSubscriptionItemId: String
    }
}

extension Chargebee.Path {
    public func omnichannelSubscriptionItem(_ omnichannelSubscriptionItemId: String) -> Chargebee.Path.OmnichannelSubscriptionItem {
        .init(contract: contract, omnichannelSubscriptionItemId: omnichannelSubscriptionItemId)
    }
}
