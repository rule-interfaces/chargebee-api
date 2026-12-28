public import Chargebee_Contracts_1
public import Chargebee_Types

extension Chargebee.Path.Subscription {
    public struct ApplicableAlerts: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var applicableAlerts: Chargebee.Path.Subscription.ApplicableAlerts { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.ApplicableAlerts {
    public func list(
        _ query: ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery,
        _ headers: ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.ApplicableAlerts.Reply.List {
        try await self.contract.subscriptions.applicableAlerts.list(subscriptionId: self.subscriptionId, query, headers)
    }
}
