public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path {
    public struct Usages: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var usages: Chargebee.Path.Usages { .init(contract: contract) }
}

extension Chargebee.Path.Usages {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        id: ChargebeeContracts5.Usages.Request.ListQuery.Id? = nil,
        subscriptionId: ChargebeeContracts5.Usages.Request.ListQuery.SubscriptionId? = nil,
        usageDate: ChargebeeContracts5.Usages.Request.ListQuery.UsageDate? = nil,
        updatedAt: ChargebeeContracts5.Usages.Request.ListQuery.UpdatedAt? = nil,
        itemPriceId: ChargebeeContracts5.Usages.Request.ListQuery.ItemPriceId? = nil,
        invoiceId: ChargebeeContracts5.Usages.Request.ListQuery.InvoiceId? = nil,
        source: ChargebeeContracts5.Usages.Request.ListQuery.Source? = nil,
        sortBy: ChargebeeContracts5.Usages.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Usages.Reply.List {
        try await self.contract.usages.list(
            ChargebeeContracts5.Usages.Request.ListQuery(
                limit: limit,
                offset: offset,
                id: id,
                subscriptionId: subscriptionId,
                usageDate: usageDate,
                updatedAt: updatedAt,
                itemPriceId: itemPriceId,
                invoiceId: invoiceId,
                source: source,
                sortBy: sortBy
            ),
            ChargebeeContracts5.Usages.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
