public import Chargebee_Contracts_2
public import Coder
public import Email

extension Chargebee.Path.PaymentSources {
    public struct CreateUsingPaymentIntent: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PaymentSources {
    public var createUsingPaymentIntent: Chargebee.Path.PaymentSources.CreateUsingPaymentIntent { .init(contract: contract) }
}

extension Chargebee.Path.PaymentSources.CreateUsingPaymentIntent {
    public func create(
        customerId: String,
        replacePrimaryPaymentSource: Bool? = nil,
        paymentIntent: ChargebeeContracts2.PaymentSources.CreateUsingPaymentIntent.Request.Create.PaymentIntent? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.CreateUsingPaymentIntent.Reply.Create {
        try await self.contract.paymentSources.createUsingPaymentIntent.create(
            ChargebeeContracts2.PaymentSources.CreateUsingPaymentIntent.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.PaymentSources.CreateUsingPaymentIntent.Request.Create(customerId: customerId, replacePrimaryPaymentSource: replacePrimaryPaymentSource, paymentIntent: paymentIntent)
        )
    }
}
