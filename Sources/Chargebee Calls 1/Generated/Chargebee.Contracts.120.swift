public import Chargebee_Types

extension Chargebee.Path {
    public struct InAppSubscriptions: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var inAppSubscriptions: Chargebee.Path.InAppSubscriptions { .init(contract: contract) }
}
