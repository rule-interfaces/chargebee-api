public import Chargebee_Contracts_4
public import Coder
public import Email

extension Chargebee.Path.HostedPages {
    public struct AcceptQuote: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.HostedPages {
    public var acceptQuote: Chargebee.Path.HostedPages.AcceptQuote { .init(contract: contract) }
}

extension Chargebee.Path.HostedPages.AcceptQuote {
    public func create(
        brandId: String? = nil,
        redirectUrl: String? = nil,
        layout: ChargebeeContracts4.HostedPages.AcceptQuote.Request.Create.Layout? = nil,
        quote: ChargebeeContracts4.HostedPages.AcceptQuote.Request.Create.Quote? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.AcceptQuote.Reply.Create {
        try await self.contract.hostedPages.acceptQuote.create(
            ChargebeeContracts4.HostedPages.AcceptQuote.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts4.HostedPages.AcceptQuote.Request.Create(brandId: brandId, redirectUrl: redirectUrl, layout: layout, quote: quote)
        )
    }
}
