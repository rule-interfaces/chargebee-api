public import Chargebee_Contracts_2
public import Coder
public import Email
public import JSON

extension Chargebee.Path.PaymentSources {
    public struct CreateUsingTempToken: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PaymentSources {
    public var createUsingTempToken: Chargebee.Path.PaymentSources.CreateUsingTempToken { .init(contract: contract) }
}

extension Chargebee.Path.PaymentSources.CreateUsingTempToken {
    public func create(
        customerId: String,
        type: ChargebeeContracts2.PaymentSources.CreateUsingTempToken.Request.Create.TypeValue,
        tmpToken: String,
        gatewayAccountId: String? = nil,
        issuingCountry: String? = nil,
        replacePrimaryPaymentSource: Bool? = nil,
        additionalInformation: Chargebee.Encoded<JSON>? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.CreateUsingTempToken.Reply.Create {
        try await self.contract.paymentSources.createUsingTempToken.create(
            ChargebeeContracts2.PaymentSources.CreateUsingTempToken.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.PaymentSources.CreateUsingTempToken.Request.Create(
                customerId: customerId,
                type: type,
                tmpToken: tmpToken,
                gatewayAccountId: gatewayAccountId,
                issuingCountry: issuingCountry,
                replacePrimaryPaymentSource: replacePrimaryPaymentSource,
                additionalInformation: additionalInformation
            )
        )
    }
}
