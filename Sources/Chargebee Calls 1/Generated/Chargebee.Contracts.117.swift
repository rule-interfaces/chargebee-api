public import Chargebee_Contracts_6
public import Coder
public import Email

extension Chargebee.Path {
    public struct Features: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var features: Chargebee.Path.Features { .init(contract: contract) }
}

extension Chargebee.Path.Features {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        name: ChargebeeContracts6.Features.Request.ListQuery.Name? = nil,
        id: ChargebeeContracts6.Features.Request.ListQuery.Id? = nil,
        status: ChargebeeContracts6.Features.Request.ListQuery.Status? = nil,
        type: ChargebeeContracts6.Features.Request.ListQuery.TypeValue? = nil,
        metered: ChargebeeContracts6.Features.Request.ListQuery.Metered? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Features.Reply.List {
        try await self.contract.features.list(
            ChargebeeContracts6.Features.Request.ListQuery(limit: limit, offset: offset, name: name, id: id, status: status, type: type, metered: metered),
            ChargebeeContracts6.Features.Request.ListHeaders(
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
        type: ChargebeeContracts6.Features.Request.Create.TypeValue? = nil,
        status: ChargebeeContracts6.Features.Request.Create.Status? = nil,
        unit: String? = nil,
        levels: ChargebeeContracts6.Features.Request.Create.Levels? = nil,
        additional: [String: String] = [:],
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Features.Reply.Create {
        try await self.contract.features.create(
            ChargebeeContracts6.Features.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.Features.Request.Create(name: name, id: id, description: description, type: type, status: status, unit: unit, levels: levels, additional: additional)
        )
    }
}
