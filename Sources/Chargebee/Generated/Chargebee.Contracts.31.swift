public import Chargebee_Calls_1
public import Chargebee_Contracts_6
public import Coder
public import Email

extension Chargebee.Path.Item {
    public struct ItemEntitlements: Sendable {
        package let contract: ChargebeeContracts.API
        package let itemId: String
    }
}

extension Chargebee.Path.Item {
    public var itemEntitlements: Chargebee.Path.Item.ItemEntitlements { .init(contract: contract, itemId: itemId) }
}

extension Chargebee.Path.Item.ItemEntitlements {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.ItemEntitlements.Reply.List {
        try await self.contract.items.itemEntitlements.list(
            itemId: self.itemId,
            ChargebeeContracts6.Items.ItemEntitlements.Request.ListQuery(limit: limit, offset: offset),
            ChargebeeContracts6.Items.ItemEntitlements.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        action: ChargebeeContracts6.Items.ItemEntitlements.Request.Create.Action,
        itemEntitlements: ChargebeeContracts6.Items.ItemEntitlements.Request.Create.ItemEntitlements? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.ItemEntitlements.Reply.Create {
        try await self.contract.items.itemEntitlements.create(
            itemId: self.itemId,
            ChargebeeContracts6.Items.ItemEntitlements.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.Items.ItemEntitlements.Request.Create(action: action, itemEntitlements: itemEntitlements)
        )
    }
}
