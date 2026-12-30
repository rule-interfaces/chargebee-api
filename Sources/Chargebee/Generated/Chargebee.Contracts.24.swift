public import Chargebee_Calls_1
public import Chargebee_Contracts_6
public import Coder
public import Email
public import JSON

extension Chargebee.Path {
    public struct PaymentIntent: Sendable {
        package let contract: ChargebeeContracts.API
        package let paymentIntentId: String
    }
}

extension Chargebee.Path {
    public func paymentIntent(_ paymentIntentId: String) -> Chargebee.Path.PaymentIntent { .init(contract: contract, paymentIntentId: paymentIntentId) }
}

extension Chargebee.Path.PaymentIntent {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PaymentIntents.Reply.Get {
        try await self.contract.paymentIntents.get(
            paymentIntentId: self.paymentIntentId,
            ChargebeeContracts6.PaymentIntents.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        amount: Int64? = nil,
        currencyCode: String? = nil,
        gatewayAccountId: String? = nil,
        paymentMethodType: ChargebeeContracts6.PaymentIntents.Request.Update.PaymentMethodType? = nil,
        successUrl: String? = nil,
        failureUrl: String? = nil,
        paymentMethodOptions: Chargebee.Encoded<JSON>? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PaymentIntents.Reply.Update {
        try await self.contract.paymentIntents.update(
            paymentIntentId: self.paymentIntentId,
            ChargebeeContracts6.PaymentIntents.Request.UpdateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.PaymentIntents.Request.Update(
                amount: amount,
                currencyCode: currencyCode,
                gatewayAccountId: gatewayAccountId,
                paymentMethodType: paymentMethodType,
                successUrl: successUrl,
                failureUrl: failureUrl,
                paymentMethodOptions: paymentMethodOptions
            )
        )
    }
}
