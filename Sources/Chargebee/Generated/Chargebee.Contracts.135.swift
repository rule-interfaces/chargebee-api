public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path.PricingPageSessions {
    public struct CreateForNewSubscription: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PricingPageSessions {
    public var createForNewSubscription: Chargebee.Path.PricingPageSessions.CreateForNewSubscription { .init(contract: contract) }
}

extension Chargebee.Path.PricingPageSessions.CreateForNewSubscription {
    public func create(
        _ headers: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.CreateHeaders,
        _ request: ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.PricingPageSessions.CreateForNewSubscription.Reply.Create {
        try await self.contract.pricingPageSessions.createForNewSubscription.create(headers, request)
    }
}
