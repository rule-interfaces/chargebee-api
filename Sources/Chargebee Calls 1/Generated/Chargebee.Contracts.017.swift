public import Chargebee_Contracts_2
public import Coder
public import Email

extension Chargebee.Path.PaymentSources {
    public struct CreateBankAccount: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PaymentSources {
    public var createBankAccount: Chargebee.Path.PaymentSources.CreateBankAccount { .init(contract: contract) }
}

extension Chargebee.Path.PaymentSources.CreateBankAccount {
    public func create(
        customerId: String,
        issuingCountry: String? = nil,
        replacePrimaryPaymentSource: Bool? = nil,
        bankAccount: ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create.BankAccount? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.CreateBankAccount.Reply.Create {
        try await self.contract.paymentSources.createBankAccount.create(
            ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts2.PaymentSources.CreateBankAccount.Request.Create(
                customerId: customerId,
                issuingCountry: issuingCountry,
                replacePrimaryPaymentSource: replacePrimaryPaymentSource,
                bankAccount: bankAccount
            )
        )
    }
}
