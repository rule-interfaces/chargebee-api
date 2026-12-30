public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email
public import JSON

extension Chargebee.Path.BusinessRules {
    public struct ApplyRules: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.BusinessRules {
    public var applyRules: Chargebee.Path.BusinessRules.ApplyRules { .init(contract: contract) }
}

extension Chargebee.Path.BusinessRules.ApplyRules {
    public func create(
        evaluate: Bool? = nil,
        ruleId: String? = nil,
        rulesetId: String? = nil,
        skipFailedRules: Bool? = nil,
        structuredExpression: Chargebee.Encoded<JSON>? = nil,
        context: Chargebee.Encoded<JSON>? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.BusinessRules.ApplyRules.Reply.Create {
        try await self.contract.businessRules.applyRules.create(
            ChargebeeContracts8.BusinessRules.ApplyRules.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.BusinessRules.ApplyRules.Request.Create(
                evaluate: evaluate,
                ruleId: ruleId,
                rulesetId: rulesetId,
                skipFailedRules: skipFailedRules,
                structuredExpression: structuredExpression,
                context: context
            )
        )
    }
}
