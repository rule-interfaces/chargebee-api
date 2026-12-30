public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path.OmnichannelSubscriptionItem {
    public struct ScheduledChanges: Sendable {
        package let contract: ChargebeeContracts.API
        package let omnichannelSubscriptionItemId: String
    }
}

extension Chargebee.Path.OmnichannelSubscriptionItem {
    public var scheduledChanges: Chargebee.Path.OmnichannelSubscriptionItem.ScheduledChanges { .init(contract: contract, omnichannelSubscriptionItemId: omnichannelSubscriptionItemId) }
}

extension Chargebee.Path.OmnichannelSubscriptionItem.ScheduledChanges {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OmnichannelSubscriptionItems.ScheduledChanges.Reply.List {
        try await self.contract.omnichannelSubscriptionItems.scheduledChanges.list(
            omnichannelSubscriptionItemId: self.omnichannelSubscriptionItemId,
            ChargebeeContracts7.OmnichannelSubscriptionItems.ScheduledChanges.Request.ListQuery(limit: limit, offset: offset),
            ChargebeeContracts7.OmnichannelSubscriptionItems.ScheduledChanges.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
