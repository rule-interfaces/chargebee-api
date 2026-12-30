public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path.PromotionalCredits {
    public struct Add: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.PromotionalCredits {
    public var add: Chargebee.Path.PromotionalCredits.Add { .init(contract: contract) }
}

extension Chargebee.Path.PromotionalCredits.Add {
    public func create(
        customerId: String,
        description: String,
        amount: Int64? = nil,
        amountInDecimal: String? = nil,
        currencyCode: String? = nil,
        creditType: ChargebeeContracts3.PromotionalCredits.Add.Request.Create.CreditType? = nil,
        reference: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.PromotionalCredits.Add.Reply.Create {
        try await self.contract.promotionalCredits.add.create(
            ChargebeeContracts3.PromotionalCredits.Add.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts3.PromotionalCredits.Add.Request.Create(
                customerId: customerId,
                description: description,
                amount: amount,
                amountInDecimal: amountInDecimal,
                currencyCode: currencyCode,
                creditType: creditType,
                reference: reference
            )
        )
    }
}
