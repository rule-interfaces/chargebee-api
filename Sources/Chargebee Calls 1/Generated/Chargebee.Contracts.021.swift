public import Chargebee_Types

extension Chargebee.Path {
    public struct Cards: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var cards: Chargebee.Path.Cards { .init(contract: contract) }
}
