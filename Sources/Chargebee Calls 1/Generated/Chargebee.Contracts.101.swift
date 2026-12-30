public import Chargebee_Contracts_5
public import Coder
public import Email

extension Chargebee.Path.Exports {
    public struct Subscriptions: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var subscriptions: Chargebee.Path.Exports.Subscriptions { .init(contract: contract) }
}

extension Chargebee.Path.Exports.Subscriptions {
    public func create(
        exportType: ChargebeeContracts5.Exports.Subscriptions.Request.Create.ExportType? = nil,
        itemId: ChargebeeContracts5.Exports.Subscriptions.Request.Create.ItemId? = nil,
        itemPriceId: ChargebeeContracts5.Exports.Subscriptions.Request.Create.ItemPriceId? = nil,
        cancelReasonCode: ChargebeeContracts5.Exports.Subscriptions.Request.Create.CancelReasonCode? = nil,
        subscription: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Subscriptions.Reply.Create {
        try await self.contract.exports.subscriptions.create(
            ChargebeeContracts5.Exports.Subscriptions.Request.CreateHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            ),
            ChargebeeContracts5.Exports.Subscriptions.Request.Create(exportType: exportType, itemId: itemId, itemPriceId: itemPriceId, cancelReasonCode: cancelReasonCode, subscription: subscription)
        )
    }
}
