public import Chargebee_Calls_1
public import Chargebee_Contracts_4
public import Coder
public import Email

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
        limit: Int32? = nil,
        offset: String? = nil,
        entityId: ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListQuery.EntityId? = nil,
        startDate: ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListQuery.StartDate? = nil,
        endDate: ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListQuery.EndDate? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.QuoteEntitlements.Reply.List {
        try await self.contract.quotes.quoteEntitlements.list(
            quoteId: self.quoteId,
            ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListQuery(limit: limit, offset: offset, entityId: entityId, startDate: startDate, endDate: endDate),
            ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
