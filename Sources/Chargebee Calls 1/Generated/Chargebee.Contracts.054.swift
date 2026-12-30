public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path.HostedPages {
    public struct ClaimGift: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var claimGift: Chargebee.Path.HostedPages.ClaimGift { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.ClaimGift {
    public func create(
        brandId: String? = nil,
        redirectUrl: String? = nil,
        gift: ChargebeeContracts4.HostedPages.ClaimGift.Request.Create.Gift? = nil,
        customer: ChargebeeContracts4.HostedPages.ClaimGift.Request.Create.Customer? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.ClaimGift.Reply.Create {
        try await self.contract.hostedPages.claimGift.create(
            ChargebeeContracts4.HostedPages.ClaimGift.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.HostedPages.ClaimGift.Request.Create(brandId: brandId, redirectUrl: redirectUrl, gift: gift, customer: customer)
        )
    }
}
