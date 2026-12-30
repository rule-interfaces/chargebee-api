public import Chargebee_Types

extension Chargebee.Path {
    public struct Estimates: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var estimates: Chargebee.Path.Estimates { .init(contract: contract) }
}
