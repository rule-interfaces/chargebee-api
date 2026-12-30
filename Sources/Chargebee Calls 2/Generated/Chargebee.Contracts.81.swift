public import Chargebee_Calls_1
public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path {
    public struct PromotionalCredit: Sendable {
        package let contract: ChargebeeContracts.API
        package let accountCreditId: String
    }
}

extension Chargebee.Path {
    public func promotionalCredit(_ accountCreditId: String) -> Chargebee.Path.PromotionalCredit { .init(contract: contract, accountCreditId: accountCreditId) }
}

extension Chargebee.Path.PromotionalCredit {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.PromotionalCredits.Reply.Get {
        try await self.contract.promotionalCredits.get(
            accountCreditId: self.accountCreditId,
            ChargebeeContracts3.PromotionalCredits.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
