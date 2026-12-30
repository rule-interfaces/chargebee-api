public import Chargebee_Calls_1
public import Chargebee_Contracts_6
public import Coder
public import Email

extension Chargebee.Path.ItemPrice {
    public struct ApplicableItemPrices: Sendable {
        package let contract: ChargebeeContracts.API
        package let itemPriceId: String
    }
}

extension Chargebee.Path.ItemPrice {
    public var applicableItemPrices: Chargebee.Path.ItemPrice.ApplicableItemPrices { .init(contract: contract, itemPriceId: itemPriceId) }
}

extension Chargebee.Path.ItemPrice.ApplicableItemPrices {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        itemId: String? = nil,
        sortBy: ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Reply.List {
        try await self.contract.itemPrices.applicableItemPrices.list(
            itemPriceId: self.itemPriceId,
            ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListQuery(limit: limit, offset: offset, itemId: itemId, sortBy: sortBy),
            ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
