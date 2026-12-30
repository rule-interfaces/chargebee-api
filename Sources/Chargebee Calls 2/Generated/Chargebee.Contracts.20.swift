public import Chargebee_Calls_1

extension Chargebee.Path {
    public struct Rules: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var rules: Chargebee.Path.Rules { .init(contract: contract) }
}
