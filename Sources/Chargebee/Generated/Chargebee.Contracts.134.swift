public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path.PricingPageSessions {
    public struct CreateForExistingSubscription: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PricingPageSessions {
    public var createForExistingSubscription: Chargebee.Path.PricingPageSessions.CreateForExistingSubscription { .init(contract: contract) }
}

extension Chargebee.Path.PricingPageSessions.CreateForExistingSubscription {
    public func create(
        _ headers: ChargebeeContracts7.PricingPageSessions.CreateForExistingSubscription.Request.CreateHeaders,
        _ request: ChargebeeContracts7.PricingPageSessions.CreateForExistingSubscription.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.PricingPageSessions.CreateForExistingSubscription.Reply.Create {
        try await self.contract.pricingPageSessions.createForExistingSubscription.create(headers, request)
    }
}
