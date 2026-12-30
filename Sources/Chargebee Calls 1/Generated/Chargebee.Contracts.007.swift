public import Chargebee_Types

extension Chargebee.Path {
    public struct Tokens: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var tokens: Chargebee.Path.Tokens { .init(contract: contract) }
}
