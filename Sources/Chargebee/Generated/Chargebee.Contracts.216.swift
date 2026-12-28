public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.Quote {
    public struct QuoteLineGroups: Sendable {
        package let contract: ChargebeeContracts.API
        package let quoteId: String
    }
}

extension Chargebee.Path.Quote {
    public var quoteLineGroups: Chargebee.Path.Quote.QuoteLineGroups { .init(contract: contract, quoteId: quoteId) }
}

extension Chargebee.Path.Quote.QuoteLineGroups {
    public func list(
        _ query: ChargebeeContracts4.Quotes.QuoteLineGroups.Request.ListQuery,
        _ headers: ChargebeeContracts4.Quotes.QuoteLineGroups.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.QuoteLineGroups.Reply.List {
        try await self.contract.quotes.quoteLineGroups.list(quoteId: self.quoteId, query, headers)
    }
}
