public import Chargebee_Types

extension Chargebee.Path {
    public struct Exports: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var exports: Chargebee.Path.Exports { .init(contract: contract) }
}
