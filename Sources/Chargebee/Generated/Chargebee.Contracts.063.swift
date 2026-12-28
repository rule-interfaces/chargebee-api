public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.Quotes {
    public struct UpdateSubscriptionQuoteForItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Quotes {
    public var updateSubscriptionQuoteForItems: Chargebee.Path.Quotes.UpdateSubscriptionQuoteForItems { .init(contract: contract) }
}

extension Chargebee.Path.Quotes.UpdateSubscriptionQuoteForItems {
    public func create(
        _ headers: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.CreateHeaders,
        _ request: ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.UpdateSubscriptionQuoteForItems.Reply.Create {
        try await self.contract.quotes.updateSubscriptionQuoteForItems.create(headers, request)
    }
}
