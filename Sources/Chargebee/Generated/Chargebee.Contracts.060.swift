public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.Estimates {
    public struct GiftSubscriptionForItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Estimates {
    public var giftSubscriptionForItems: Chargebee.Path.Estimates.GiftSubscriptionForItems { .init(contract: contract) }
}

extension Chargebee.Path.Estimates.GiftSubscriptionForItems {
    public func create(
        _ headers: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.CreateHeaders,
        _ request: ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Estimates.GiftSubscriptionForItems.Reply.Create {
        try await self.contract.estimates.giftSubscriptionForItems.create(headers, request)
    }
}
