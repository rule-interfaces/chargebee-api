public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path.HostedPages {
    public struct CollectNow: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var collectNow: Chargebee.Path.HostedPages.CollectNow { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.CollectNow {
    public func create(
        brandId: String? = nil,
        redirectUrl: String? = nil,
        currencyCode: String? = nil,
        paymentMethodSavePolicy: ChargebeeContracts4.HostedPages.CollectNow.Request.Create.PaymentMethodSavePolicy? = nil,
        customer: ChargebeeContracts4.HostedPages.CollectNow.Request.Create.Customer? = nil,
        card: ChargebeeContracts4.HostedPages.CollectNow.Request.Create.Card? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.CollectNow.Reply.Create {
        try await self.contract.hostedPages.collectNow.create(
            ChargebeeContracts4.HostedPages.CollectNow.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.HostedPages.CollectNow.Request.Create(
                brandId: brandId,
                redirectUrl: redirectUrl,
                currencyCode: currencyCode,
                paymentMethodSavePolicy: paymentMethodSavePolicy,
                customer: customer,
                card: card
            )
        )
    }
}
