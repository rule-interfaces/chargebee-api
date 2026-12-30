public import Chargebee_Types

extension Chargebee.Path {
    public struct AttachedItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var attachedItems: Chargebee.Path.AttachedItems { .init(contract: contract) }
}
