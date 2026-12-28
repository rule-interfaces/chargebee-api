public import Chargebee_Contracts_8
public import Chargebee_Types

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
        _ query: ChargebeeContracts8.BusinessRulesets.Rules.Request.GetQuery,
        _ headers: ChargebeeContracts8.BusinessRulesets.Rules.Request.GetHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.BusinessRulesets.Rules.Reply.Get {
        try await self.contract.businessRulesets.rules.get(businessRulesetId: self.businessRulesetId, query, headers)
    }
}
