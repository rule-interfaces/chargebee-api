public import Chargebee_Contracts_6
public import Coder
public import Email

extension Chargebee.Path {
    public struct PriceRamps: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var priceRamps: Chargebee.Path.PriceRamps { .init(contract: contract) }
}

extension Chargebee.Path.PriceRamps {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        id: ChargebeeContracts6.PriceRamps.Request.ListQuery.Id? = nil,
        itemPriceId: ChargebeeContracts6.PriceRamps.Request.ListQuery.ItemPriceId? = nil,
        status: ChargebeeContracts6.PriceRamps.Request.ListQuery.Status? = nil,
        updatedAt: ChargebeeContracts6.PriceRamps.Request.ListQuery.UpdatedAt? = nil,
        businessEntityId: ChargebeeContracts6.PriceRamps.Request.ListQuery.BusinessEntityId? = nil,
        includeSiteLevelResources: ChargebeeContracts6.PriceRamps.Request.ListQuery.IncludeSiteLevelResources? = nil,
        sortBy: ChargebeeContracts6.PriceRamps.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PriceRamps.Reply.List {
        try await self.contract.priceRamps.list(
            ChargebeeContracts6.PriceRamps.Request.ListQuery(
                limit: limit,
                offset: offset,
                id: id,
                itemPriceId: itemPriceId,
                status: status,
                updatedAt: updatedAt,
                businessEntityId: businessEntityId,
                includeSiteLevelResources: includeSiteLevelResources,
                sortBy: sortBy
            ),
            ChargebeeContracts6.PriceRamps.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        itemPriceId: String,
        businessEntityId: String? = nil,
        rampIntervals: ChargebeeContracts6.PriceRamps.Request.Create.RampIntervals? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PriceRamps.Reply.Create {
        try await self.contract.priceRamps.create(
            ChargebeeContracts6.PriceRamps.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.PriceRamps.Request.Create(itemPriceId: itemPriceId, businessEntityId: businessEntityId, rampIntervals: rampIntervals)
        )
    }
}
