public import Chargebee_Types

extension Chargebee.Path {
    public struct FullExports: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var fullExports: Chargebee.Path.FullExports { .init(contract: contract) }
}
