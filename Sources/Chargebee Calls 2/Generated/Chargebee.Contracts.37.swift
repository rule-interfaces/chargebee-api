public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email
public import JSON

extension Chargebee.Path {
    public struct BusinessRulesets: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var businessRulesets: Chargebee.Path.BusinessRulesets { .init(contract: contract) }
}

extension Chargebee.Path.BusinessRulesets {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        active: ChargebeeContracts8.BusinessRulesets.Request.ListQuery.Active? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.BusinessRulesets.Reply.List {
        try await self.contract.businessRulesets.list(
            ChargebeeContracts8.BusinessRulesets.Request.ListQuery(limit: limit, offset: offset, active: active),
            ChargebeeContracts8.BusinessRulesets.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        name: String,
        id: String? = nil,
        description: String? = nil,
        executeMode: ChargebeeContracts8.BusinessRulesets.Request.Create.ExecuteMode? = nil,
        rules: Chargebee.Encoded<[JSON]>? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.BusinessRulesets.Reply.Create {
        try await self.contract.businessRulesets.create(
            ChargebeeContracts8.BusinessRulesets.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.BusinessRulesets.Request.Create(name: name, id: id, description: description, executeMode: executeMode, rules: rules)
        )
    }
}
