public import Chargebee_Calls_1

extension Chargebee.Path {
    public struct OmnichannelSubscriptionItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var omnichannelSubscriptionItems: Chargebee.Path.OmnichannelSubscriptionItems { .init(contract: contract) }
}
