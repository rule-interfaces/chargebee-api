public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path {
    public struct Quotes: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var quotes: Chargebee.Path.Quotes { .init(contract: contract) }
}

extension Chargebee.Path.Quotes {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        includeDeleted: Bool? = nil,
        id: ChargebeeContracts4.Quotes.Request.ListQuery.Id? = nil,
        customerId: ChargebeeContracts4.Quotes.Request.ListQuery.CustomerId? = nil,
        subscriptionId: ChargebeeContracts4.Quotes.Request.ListQuery.SubscriptionId? = nil,
        status: ChargebeeContracts4.Quotes.Request.ListQuery.Status? = nil,
        date: ChargebeeContracts4.Quotes.Request.ListQuery.Date? = nil,
        updatedAt: ChargebeeContracts4.Quotes.Request.ListQuery.UpdatedAt? = nil,
        sortBy: ChargebeeContracts4.Quotes.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.Reply.List {
        try await self.contract.quotes.list(
            ChargebeeContracts4.Quotes.Request.ListQuery(
                limit: limit,
                offset: offset,
                includeDeleted: includeDeleted,
                id: id,
                customerId: customerId,
                subscriptionId: subscriptionId,
                status: status,
                date: date,
                updatedAt: updatedAt,
                sortBy: sortBy
            ),
            ChargebeeContracts4.Quotes.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
