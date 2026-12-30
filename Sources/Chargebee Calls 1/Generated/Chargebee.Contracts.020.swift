public import Chargebee_Contracts_2
public import Coder
public import Email

extension Chargebee.Path.VirtualBankAccounts {
    public struct CreateUsingPermanentToken: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.VirtualBankAccounts {
    public var createUsingPermanentToken: Chargebee.Path.VirtualBankAccounts.CreateUsingPermanentToken { .init(contract: contract) }
}

extension Chargebee.Path.VirtualBankAccounts.CreateUsingPermanentToken {
    public func create(
        customerId: String,
        referenceId: String,
        gatewayAccountId: String? = nil,
        scheme: ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Request.Create.Scheme? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Reply.Create {
        try await self.contract.virtualBankAccounts.createUsingPermanentToken.create(
            ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.VirtualBankAccounts.CreateUsingPermanentToken.Request.Create(customerId: customerId, referenceId: referenceId, gatewayAccountId: gatewayAccountId, scheme: scheme)
        )
    }
}
