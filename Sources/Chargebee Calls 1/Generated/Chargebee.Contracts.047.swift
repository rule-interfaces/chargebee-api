public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path.HostedPages {
    public struct ExtendSubscription: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var extendSubscription: Chargebee.Path.HostedPages.ExtendSubscription { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.ExtendSubscription {
    public func create(
        brandId: String? = nil,
        expiry: Int32? = nil,
        billingCycle: Int32? = nil,
        subscription: ChargebeeContracts4.HostedPages.ExtendSubscription.Request.Create.Subscription? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.ExtendSubscription.Reply.Create {
        try await self.contract.hostedPages.extendSubscription.create(
            ChargebeeContracts4.HostedPages.ExtendSubscription.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.HostedPages.ExtendSubscription.Request.Create(brandId: brandId, expiry: expiry, billingCycle: billingCycle, subscription: subscription)
        )
    }
}
