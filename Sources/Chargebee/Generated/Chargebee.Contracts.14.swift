public import Chargebee_Calls_1
public import Chargebee_Contracts_4
public import Coder
public import Email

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
        limit: Int32? = nil,
        offset: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.QuoteLineGroups.Reply.List {
        try await self.contract.quotes.quoteLineGroups.list(
            quoteId: self.quoteId,
            ChargebeeContracts4.Quotes.QuoteLineGroups.Request.ListQuery(limit: limit, offset: offset),
            ChargebeeContracts4.Quotes.QuoteLineGroups.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
