public import Chargebee_Types

extension Chargebee.Path {
    public struct PricingPageSessions: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var pricingPageSessions: Chargebee.Path.PricingPageSessions { .init(contract: contract) }
}
