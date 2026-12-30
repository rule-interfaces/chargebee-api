public import Chargebee_Calls_1
public import Chargebee_Contracts_6
public import Coder
public import Email

extension Chargebee.Path {
    public struct AttachedItem: Sendable {
        package let contract: ChargebeeContracts.API
        package let attachedItemId: String
    }
}

extension Chargebee.Path {
    public func attachedItem(_ attachedItemId: String) -> Chargebee.Path.AttachedItem { .init(contract: contract, attachedItemId: attachedItemId) }
}

extension Chargebee.Path.AttachedItem {
    public func get(
        parentItemId: String,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.AttachedItems.Reply.Get {
        try await self.contract.attachedItems.get(
            attachedItemId: self.attachedItemId,
            ChargebeeContracts6.AttachedItems.Request.GetQuery(parentItemId: parentItemId),
            ChargebeeContracts6.AttachedItems.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func update(
        parentItemId: String,
        type: ChargebeeContracts6.AttachedItems.Request.Update.TypeValue? = nil,
        billingCycles: Int32? = nil,
        quantity: Int32? = nil,
        quantityInDecimal: String? = nil,
        chargeOnEvent: ChargebeeContracts6.AttachedItems.Request.Update.ChargeOnEvent? = nil,
        chargeOnce: Bool? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.AttachedItems.Reply.Update {
        try await self.contract.attachedItems.update(
            attachedItemId: self.attachedItemId,
            ChargebeeContracts6.AttachedItems.Request.UpdateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.AttachedItems.Request.Update(
                parentItemId: parentItemId,
                type: type,
                billingCycles: billingCycles,
                quantity: quantity,
                quantityInDecimal: quantityInDecimal,
                chargeOnEvent: chargeOnEvent,
                chargeOnce: chargeOnce
            )
        )
    }

    public func delete(
        parentItemId: String,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.AttachedItems.Reply.Delete {
        try await self.contract.attachedItems.delete(
            attachedItemId: self.attachedItemId,
            ChargebeeContracts6.AttachedItems.Request.DeleteHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts6.AttachedItems.Request.Delete(parentItemId: parentItemId)
        )
    }
}
