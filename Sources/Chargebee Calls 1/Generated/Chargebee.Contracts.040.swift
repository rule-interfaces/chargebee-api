public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path {
    public struct Gifts: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var gifts: Chargebee.Path.Gifts { .init(contract: contract) }
}

extension Chargebee.Path.Gifts {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        status: ChargebeeContracts4.Gifts.Request.ListQuery.Status? = nil,
        giftReceiver: ChargebeeContracts4.Gifts.Request.ListQuery.GiftReceiver? = nil,
        gifter: ChargebeeContracts4.Gifts.Request.ListQuery.Gifter? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Gifts.Reply.List {
        try await self.contract.gifts.list(
            ChargebeeContracts4.Gifts.Request.ListQuery(limit: limit, offset: offset, status: status, giftReceiver: giftReceiver, gifter: gifter),
            ChargebeeContracts4.Gifts.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
