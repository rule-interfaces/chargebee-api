public import Chargebee_Types

extension Chargebee.Path {
    public struct OmnichannelSubscriptionItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var omnichannelSubscriptionItems: Chargebee.Path.OmnichannelSubscriptionItems { .init(contract: contract) }
}
