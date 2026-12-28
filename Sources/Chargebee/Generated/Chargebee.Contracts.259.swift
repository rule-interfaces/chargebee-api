public import Chargebee_Contracts_7
public import Chargebee_Types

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
        _ query: ChargebeeContracts7.OmnichannelSubscriptionItems.ScheduledChanges.Request.ListQuery,
        _ headers: ChargebeeContracts7.OmnichannelSubscriptionItems.ScheduledChanges.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OmnichannelSubscriptionItems.ScheduledChanges.Reply.List {
        try await self.contract.omnichannelSubscriptionItems.scheduledChanges.list(omnichannelSubscriptionItemId: self.omnichannelSubscriptionItemId, query, headers)
    }
}
