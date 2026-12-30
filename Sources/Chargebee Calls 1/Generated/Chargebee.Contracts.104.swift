public import Chargebee_Contracts_6
public import Coder
public import Email
public import JSON

extension Chargebee.Path {
    public struct PaymentIntents: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var paymentIntents: Chargebee.Path.PaymentIntents { .init(contract: contract) }
}

extension Chargebee.Path.PaymentIntents {
    public func create(
        amount: Int64,
        currencyCode: String,
        businessEntityId: String? = nil,
        brandId: String? = nil,
        customerId: String? = nil,
        gatewayAccountId: String? = nil,
        referenceId: String? = nil,
        deferPaymentMethodType: Bool? = nil,
        paymentMethodType: ChargebeeContracts6.PaymentIntents.Request.Create.PaymentMethodType? = nil,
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
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PaymentIntents.Reply.Create {
        try await self.contract.paymentIntents.create(
            ChargebeeContracts6.PaymentIntents.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.PaymentIntents.Request.Create(
                amount: amount,
                currencyCode: currencyCode,
                businessEntityId: businessEntityId,
                brandId: brandId,
                customerId: customerId,
                gatewayAccountId: gatewayAccountId,
                referenceId: referenceId,
                deferPaymentMethodType: deferPaymentMethodType,
                paymentMethodType: paymentMethodType,
                successUrl: successUrl,
                failureUrl: failureUrl,
                paymentMethodOptions: paymentMethodOptions
            )
        )
    }
}
