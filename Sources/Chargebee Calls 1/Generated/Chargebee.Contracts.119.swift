public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct Entitlements: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var entitlements: Chargebee.Path.Entitlements { .init(contract: contract) }
}

extension Chargebee.Path.Entitlements {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        featureId: ChargebeeContracts7.Entitlements.Request.ListQuery.FeatureId? = nil,
        entityType: ChargebeeContracts7.Entitlements.Request.ListQuery.EntityType? = nil,
        entityId: ChargebeeContracts7.Entitlements.Request.ListQuery.EntityId? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Entitlements.Reply.List {
        try await self.contract.entitlements.list(
            ChargebeeContracts7.Entitlements.Request.ListQuery(limit: limit, offset: offset, featureId: featureId, entityType: entityType, entityId: entityId),
            ChargebeeContracts7.Entitlements.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        action: ChargebeeContracts7.Entitlements.Request.Create.Action,
        changeReason: String? = nil,
        entitlements: ChargebeeContracts7.Entitlements.Request.Create.Entitlements? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Entitlements.Reply.Create {
        try await self.contract.entitlements.create(
            ChargebeeContracts7.Entitlements.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts7.Entitlements.Request.Create(action: action, changeReason: changeReason, entitlements: entitlements)
        )
    }
}
