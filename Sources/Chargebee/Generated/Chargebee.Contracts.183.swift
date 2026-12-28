public import Chargebee_Contracts_1
public import Chargebee_Types

extension Chargebee.Path.Subscription {
    public struct AlertStatuses: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var alertStatuses: Chargebee.Path.Subscription.AlertStatuses { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.AlertStatuses {
    public func list(
        _ query: ChargebeeContracts1.Subscriptions.AlertStatuses.Request.ListQuery,
        _ headers: ChargebeeContracts1.Subscriptions.AlertStatuses.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.AlertStatuses.Reply.List {
        try await self.contract.subscriptions.alertStatuses.list(subscriptionId: self.subscriptionId, query, headers)
    }
}
