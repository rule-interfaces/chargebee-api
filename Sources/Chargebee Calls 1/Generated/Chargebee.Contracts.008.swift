public import Chargebee_Contracts_2
public import Coder
public import Email
public import JSON

extension Chargebee.Path.Tokens {
    public struct CreateUsingTempToken: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Tokens {
    public var createUsingTempToken: Chargebee.Path.Tokens.CreateUsingTempToken { .init(contract: contract) }
}

extension Chargebee.Path.Tokens.CreateUsingTempToken {
    public func create(
        paymentMethodType: ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.Create.PaymentMethodType,
        idAtVault: String,
        gatewayAccountId: String? = nil,
        gwObjType: String? = nil,
        currencyCode: String? = nil,
        additionalInformation: Chargebee.Encoded<JSON>? = nil,
        browserDetails: Chargebee.Encoded<JSON>? = nil,
        tokenAdditionalDetail: ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.Create.TokenAdditionalDetail? = nil,
        tokenBillingAddress: ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.Create.TokenBillingAddress? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Tokens.CreateUsingTempToken.Reply.Create {
        try await self.contract.tokens.createUsingTempToken.create(
            ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.Tokens.CreateUsingTempToken.Request.Create(
                paymentMethodType: paymentMethodType,
                idAtVault: idAtVault,
                gatewayAccountId: gatewayAccountId,
                gwObjType: gwObjType,
                currencyCode: currencyCode,
                additionalInformation: additionalInformation,
                browserDetails: browserDetails,
                tokenAdditionalDetail: tokenAdditionalDetail,
                tokenBillingAddress: tokenBillingAddress
            )
        )
    }
}
