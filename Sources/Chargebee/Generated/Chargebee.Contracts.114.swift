public import Chargebee_Types

extension Chargebee.Path {
    public struct InAppSubscriptions: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var inAppSubscriptions: Chargebee.Path.InAppSubscriptions { .init(contract: contract) }
}

extension Chargebee.Path {
    public struct NonSubscriptions: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var nonSubscriptions: Chargebee.Path.NonSubscriptions { .init(contract: contract) }
}
