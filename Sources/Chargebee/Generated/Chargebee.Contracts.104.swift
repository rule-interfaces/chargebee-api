public import Chargebee_Types

extension Chargebee.Path {
    public struct Variants: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var variants: Chargebee.Path.Variants { .init(contract: contract) }
}
