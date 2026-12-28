public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.Quote {
    public struct QuoteEntitlements: Sendable {
        package let contract: ChargebeeContracts.API
        package let quoteId: String
    }
}

extension Chargebee.Path.Quote {
    public var quoteEntitlements: Chargebee.Path.Quote.QuoteEntitlements { .init(contract: contract, quoteId: quoteId) }
}

extension Chargebee.Path.Quote.QuoteEntitlements {
    public func list(
        _ query: ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListQuery,
        _ headers: ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.QuoteEntitlements.Reply.List {
        try await self.contract.quotes.quoteEntitlements.list(quoteId: self.quoteId, query, headers)
    }
}
