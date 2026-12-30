public import Chargebee_Calls_1
public import Chargebee_Contracts_6
public import Coder
public import Email

extension Chargebee.Path.Item {
    public struct AttachedItems: Sendable {
        package let contract: ChargebeeContracts.API
        package let itemId: String
    }
}

extension Chargebee.Path.Item {
    public var attachedItems: Chargebee.Path.Item.AttachedItems { .init(contract: contract, itemId: itemId) }
}

extension Chargebee.Path.Item.AttachedItems {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        id: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.Id? = nil,
        itemId: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemId? = nil,
        type: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.TypeValue? = nil,
        itemType: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemType? = nil,
        chargeOnEvent: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ChargeOnEvent? = nil,
        updatedAt: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.UpdatedAt? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.AttachedItems.Reply.List {
        try await self.contract.items.attachedItems.list(
            itemId: self.itemId,
            ChargebeeContracts6.Items.AttachedItems.Request.ListQuery(
                limit: limit,
                offset: offset,
                id: id,
                itemId: itemId,
                type: type,
                itemType: itemType,
                chargeOnEvent: chargeOnEvent,
                updatedAt: updatedAt
            ),
            ChargebeeContracts6.Items.AttachedItems.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func create(
        itemId: String,
        type: ChargebeeContracts6.Items.AttachedItems.Request.Create.TypeValue? = nil,
        billingCycles: Int32? = nil,
        quantity: Int32? = nil,
        quantityInDecimal: String? = nil,
        chargeOnEvent: ChargebeeContracts6.Items.AttachedItems.Request.Create.ChargeOnEvent? = nil,
        chargeOnce: Bool? = nil,
        businessEntityId: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.AttachedItems.Reply.Create {
        try await self.contract.items.attachedItems.create(
            itemId: self.itemId,
            ChargebeeContracts6.Items.AttachedItems.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.Items.AttachedItems.Request.Create(
                itemId: itemId,
                type: type,
                billingCycles: billingCycles,
                quantity: quantity,
                quantityInDecimal: quantityInDecimal,
                chargeOnEvent: chargeOnEvent,
                chargeOnce: chargeOnce,
                businessEntityId: businessEntityId
            )
        )
    }
}
