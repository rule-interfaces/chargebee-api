public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path.HostedPages {
    public struct ManagePaymentSources: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var managePaymentSources: Chargebee.Path.HostedPages.ManagePaymentSources { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.ManagePaymentSources {
    public func create(
        businessEntityId: String? = nil,
        brandId: String? = nil,
        redirectUrl: String? = nil,
        customer: ChargebeeContracts4.HostedPages.ManagePaymentSources.Request.Create.Customer? = nil,
        card: ChargebeeContracts4.HostedPages.ManagePaymentSources.Request.Create.Card? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.ManagePaymentSources.Reply.Create {
        try await self.contract.hostedPages.managePaymentSources.create(
            ChargebeeContracts4.HostedPages.ManagePaymentSources.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.HostedPages.ManagePaymentSources.Request.Create(businessEntityId: businessEntityId, brandId: brandId, redirectUrl: redirectUrl, customer: customer, card: card)
        )
    }
}
