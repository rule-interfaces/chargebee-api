public import Chargebee_Contracts_6
public import Coder
public import Email

extension Chargebee.Path {
    public struct DifferentialPrices: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var differentialPrices: Chargebee.Path.DifferentialPrices { .init(contract: contract) }
}

extension Chargebee.Path.DifferentialPrices {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        itemPriceId: ChargebeeContracts6.DifferentialPrices.Request.ListQuery.ItemPriceId? = nil,
        itemId: ChargebeeContracts6.DifferentialPrices.Request.ListQuery.ItemId? = nil,
        id: ChargebeeContracts6.DifferentialPrices.Request.ListQuery.Id? = nil,
        parentItemId: ChargebeeContracts6.DifferentialPrices.Request.ListQuery.ParentItemId? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.DifferentialPrices.Reply.List {
        try await self.contract.differentialPrices.list(
            ChargebeeContracts6.DifferentialPrices.Request.ListQuery(limit: limit, offset: offset, itemPriceId: itemPriceId, itemId: itemId, id: id, parentItemId: parentItemId),
            ChargebeeContracts6.DifferentialPrices.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
