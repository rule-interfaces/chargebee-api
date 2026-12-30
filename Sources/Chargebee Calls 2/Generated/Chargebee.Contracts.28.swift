public import Chargebee_Calls_1

extension Chargebee.Path {
    public struct UsageFiles: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var usageFiles: Chargebee.Path.UsageFiles { .init(contract: contract) }
}
