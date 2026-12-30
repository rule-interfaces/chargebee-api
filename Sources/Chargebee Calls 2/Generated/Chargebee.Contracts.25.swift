public import Chargebee_Calls_1

extension Chargebee.Path {
    public struct Batch: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var batch: Chargebee.Path.Batch { .init(contract: contract) }
}
