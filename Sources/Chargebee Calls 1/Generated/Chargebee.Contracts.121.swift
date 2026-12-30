public import Chargebee_Types

extension Chargebee.Path {
    public struct NonSubscriptions: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var nonSubscriptions: Chargebee.Path.NonSubscriptions { .init(contract: contract) }
}
