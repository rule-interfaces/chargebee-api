public import Chargebee_Contracts_2
public import Coder
public import Email
public import JSON

extension Chargebee.Path.PaymentSources {
    public struct CreateUsingPermanentToken: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PaymentSources {
    public var createUsingPermanentToken: Chargebee.Path.PaymentSources.CreateUsingPermanentToken { .init(contract: contract) }
}

extension Chargebee.Path.PaymentSources.CreateUsingPermanentToken {
    public func create(
        customerId: String,
        type: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.TypeValue,
        gatewayAccountId: String? = nil,
        referenceId: String? = nil,
        issuingCountry: String? = nil,
        replacePrimaryPaymentSource: Bool? = nil,
        paymentMethodToken: String? = nil,
        customerProfileToken: String? = nil,
        networkTransactionId: String? = nil,
        mandateId: String? = nil,
        skipRetrieval: Bool? = nil,
        additionalInformation: Chargebee.Encoded<JSON>? = nil,
        card: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.Card? = nil,
        bankAccount: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BankAccount? = nil,
        billingAddress: ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create.BillingAddress? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Reply.Create {
        try await self.contract.paymentSources.createUsingPermanentToken.create(
            ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.PaymentSources.CreateUsingPermanentToken.Request.Create(
                customerId: customerId,
                type: type,
                gatewayAccountId: gatewayAccountId,
                referenceId: referenceId,
                issuingCountry: issuingCountry,
                replacePrimaryPaymentSource: replacePrimaryPaymentSource,
                paymentMethodToken: paymentMethodToken,
                customerProfileToken: customerProfileToken,
                networkTransactionId: networkTransactionId,
                mandateId: mandateId,
                skipRetrieval: skipRetrieval,
                additionalInformation: additionalInformation,
                card: card,
                bankAccount: bankAccount,
                billingAddress: billingAddress
            )
        )
    }
}
