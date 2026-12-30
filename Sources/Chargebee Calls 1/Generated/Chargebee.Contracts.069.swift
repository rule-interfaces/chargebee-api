public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path.Coupons {
    public struct Copy: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Coupons {
    public var copy: Chargebee.Path.Coupons.Copy { .init(contract: contract) }
}

extension Chargebee.Path.Coupons.Copy {
    public func create(
        fromSite: String,
        idAtFromSite: String,
        id: String? = nil,
        forSiteMerging: Bool? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Coupons.Copy.Reply.Create {
        try await self.contract.coupons.copy.create(
            ChargebeeContracts5.Coupons.Copy.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts5.Coupons.Copy.Request.Create(fromSite: fromSite, idAtFromSite: idAtFromSite, id: id, forSiteMerging: forSiteMerging)
        )
    }
}
