public import Chargebee_Calls_1
public import Chargebee_Contracts_8
public import Coder
public import Email
public import JSON

extension Chargebee.Path {
    public struct BusinessRules: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var businessRules: Chargebee.Path.BusinessRules { .init(contract: contract) }
}

extension Chargebee.Path.BusinessRules {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        draft: ChargebeeContracts8.BusinessRules.Request.ListQuery.Draft? = nil,
        active: ChargebeeContracts8.BusinessRules.Request.ListQuery.Active? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.BusinessRules.Reply.List {
        try await self.contract.businessRules.list(
            ChargebeeContracts8.BusinessRules.Request.ListQuery(limit: limit, offset: offset, draft: draft, active: active),
            ChargebeeContracts8.BusinessRules.Request.ListHeaders(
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
        structuredExpression: Chargebee.Encoded<JSON>,
        id: String? = nil,
        description: String? = nil,
        tags: Chargebee.Encoded<[JSON]>? = nil,
        actionsOnSuccess: Chargebee.Encoded<[JSON]>? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.BusinessRules.Reply.Create {
        try await self.contract.businessRules.create(
            ChargebeeContracts8.BusinessRules.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts8.BusinessRules.Request.Create(name: name, structuredExpression: structuredExpression, id: id, description: description, tags: tags, actionsOnSuccess: actionsOnSuccess)
        )
    }
}
