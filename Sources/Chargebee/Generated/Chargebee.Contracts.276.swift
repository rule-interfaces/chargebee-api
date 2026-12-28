public import Chargebee_Contracts_8
public import Chargebee_Types
public import Coder
public import Email

extension Chargebee.Path.BusinessRule {
    public struct Draft: Sendable {
        package let contract: ChargebeeContracts.API
        package let businessRuleId: String
    }
}

extension Chargebee.Path.BusinessRule {
    public var draft: Chargebee.Path.BusinessRule.Draft { .init(contract: contract, businessRuleId: businessRuleId) }
}

extension Chargebee.Path.BusinessRule.Draft {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.BusinessRules.Draft.Reply.Get {
        try await self.contract.businessRules.draft.get(
            businessRuleId: self.businessRuleId,
            ChargebeeContracts8.BusinessRules.Draft.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        _ headers: ChargebeeContracts8.BusinessRules.Draft.Request.UpdateHeaders,
        _ request: ChargebeeContracts8.BusinessRules.Draft.Request.Update
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.BusinessRules.Draft.Reply.Update {
        try await self.contract.businessRules.draft.update(businessRuleId: self.businessRuleId, headers, request)
    }
}
