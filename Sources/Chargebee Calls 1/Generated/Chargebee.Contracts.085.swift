public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path.Exports {
    public struct AttachedItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var attachedItems: Chargebee.Path.Exports.AttachedItems { .init(contract: contract) }
}

extension Chargebee.Path.Exports.AttachedItems {
    public func create(
        itemType: ChargebeeContracts5.Exports.AttachedItems.Request.Create.ItemType? = nil,
        attachedItem: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.AttachedItems.Reply.Create {
        try await self.contract.exports.attachedItems.create(
            ChargebeeContracts5.Exports.AttachedItems.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts5.Exports.AttachedItems.Request.Create(itemType: itemType, attachedItem: attachedItem)
        )
    }
}
