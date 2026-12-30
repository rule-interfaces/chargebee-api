public import Chargebee_Contracts_2
public import Coder
public import Email

extension Chargebee.Path.PaymentSources {
    public struct CreateUsingToken: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PaymentSources {
    public var createUsingToken: Chargebee.Path.PaymentSources.CreateUsingToken { .init(contract: contract) }
}

extension Chargebee.Path.PaymentSources.CreateUsingToken {
    public func create(
        customerId: String,
        tokenId: String,
        replacePrimaryPaymentSource: Bool? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.CreateUsingToken.Reply.Create {
        try await self.contract.paymentSources.createUsingToken.create(
            ChargebeeContracts2.PaymentSources.CreateUsingToken.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.PaymentSources.CreateUsingToken.Request.Create(customerId: customerId, tokenId: tokenId, replacePrimaryPaymentSource: replacePrimaryPaymentSource)
        )
    }
}
