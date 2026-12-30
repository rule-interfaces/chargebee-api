public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path.HostedPages {
    public struct PreCancel: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var preCancel: Chargebee.Path.HostedPages.PreCancel { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.PreCancel {
    public func create(
        brandId: String? = nil,
        passThruContent: String? = nil,
        cancelUrl: String? = nil,
        redirectUrl: String? = nil,
        locale: String? = nil,
        subscription: ChargebeeContracts4.HostedPages.PreCancel.Request.Create.Subscription? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.PreCancel.Reply.Create {
        try await self.contract.hostedPages.preCancel.create(
            ChargebeeContracts4.HostedPages.PreCancel.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.HostedPages.PreCancel.Request.Create(
                brandId: brandId,
                passThruContent: passThruContent,
                cancelUrl: cancelUrl,
                redirectUrl: redirectUrl,
                locale: locale,
                subscription: subscription
            )
        )
    }
}
