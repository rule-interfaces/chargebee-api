public import Chargebee_Calls_1
public import Chargebee_Contracts_6
public import Coder
public import Email

extension Chargebee.Path.Feature {
    public struct ItemEntitlements: Sendable {
        package let contract: ChargebeeContracts.API
        package let featureId: String
    }
}

extension Chargebee.Path.Feature {
    public var itemEntitlements: Chargebee.Path.Feature.ItemEntitlements { .init(contract: contract, featureId: featureId) }
}

extension Chargebee.Path.Feature.ItemEntitlements {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Features.ItemEntitlements.Reply.List {
        try await self.contract.features.itemEntitlements.list(
            featureId: self.featureId,
            ChargebeeContracts6.Features.ItemEntitlements.Request.ListQuery(limit: limit, offset: offset),
            ChargebeeContracts6.Features.ItemEntitlements.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        action: ChargebeeContracts6.Features.ItemEntitlements.Request.Create.Action,
        itemEntitlements: ChargebeeContracts6.Features.ItemEntitlements.Request.Create.ItemEntitlements? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Features.ItemEntitlements.Reply.Create {
        try await self.contract.features.itemEntitlements.create(
            featureId: self.featureId,
            ChargebeeContracts6.Features.ItemEntitlements.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.Features.ItemEntitlements.Request.Create(action: action, itemEntitlements: itemEntitlements)
        )
    }
}
