public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email

extension Chargebee.Path.BusinessRuleset {
    public struct Rules: Sendable {
        package let contract: ChargebeeContracts.API
        package let businessRulesetId: String
    }
}

extension Chargebee.Path.BusinessRuleset {
    public var rules: Chargebee.Path.BusinessRuleset.Rules { .init(contract: contract, businessRulesetId: businessRulesetId) }
}

extension Chargebee.Path.BusinessRuleset.Rules {
    public func get(
        limit: Int32? = nil,
        offset: String? = nil,
        active: ChargebeeContracts8.BusinessRulesets.Rules.Request.GetQuery.Active? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.BusinessRulesets.Rules.Reply.Get {
        try await self.contract.businessRulesets.rules.get(
            businessRulesetId: self.businessRulesetId,
            ChargebeeContracts8.BusinessRulesets.Rules.Request.GetQuery(limit: limit, offset: offset, active: active),
            ChargebeeContracts8.BusinessRulesets.Rules.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
