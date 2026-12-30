public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path {
    public struct PromotionalCredits: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var promotionalCredits: Chargebee.Path.PromotionalCredits { .init(contract: contract) }
}

extension Chargebee.Path.PromotionalCredits {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        id: ChargebeeContracts3.PromotionalCredits.Request.ListQuery.Id? = nil,
        createdAt: ChargebeeContracts3.PromotionalCredits.Request.ListQuery.CreatedAt? = nil,
        type: ChargebeeContracts3.PromotionalCredits.Request.ListQuery.TypeValue? = nil,
        customerId: ChargebeeContracts3.PromotionalCredits.Request.ListQuery.CustomerId? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.PromotionalCredits.Reply.List {
        try await self.contract.promotionalCredits.list(
            ChargebeeContracts3.PromotionalCredits.Request.ListQuery(limit: limit, offset: offset, id: id, createdAt: createdAt, type: type, customerId: customerId),
            ChargebeeContracts3.PromotionalCredits.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
