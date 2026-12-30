public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path.HostedPages {
    public struct ViewVoucher: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var viewVoucher: Chargebee.Path.HostedPages.ViewVoucher { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.ViewVoucher {
    public func create(
        paymentVoucher: ChargebeeContracts4.HostedPages.ViewVoucher.Request.Create.PaymentVoucher? = nil,
        customer: ChargebeeContracts4.HostedPages.ViewVoucher.Request.Create.Customer? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.ViewVoucher.Reply.Create {
        try await self.contract.hostedPages.viewVoucher.create(
            ChargebeeContracts4.HostedPages.ViewVoucher.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.HostedPages.ViewVoucher.Request.Create(paymentVoucher: paymentVoucher, customer: customer)
        )
    }
}
