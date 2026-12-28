public import Chargebee_Contracts_1
public import Chargebee_Types

extension Chargebee.Path.Subscription {
    public struct SubscriptionEntitlements: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var subscriptionEntitlements: Chargebee.Path.Subscription.SubscriptionEntitlements { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.SubscriptionEntitlements {
    public func list(
        _ query: ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.Request.ListQuery,
        _ headers: ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.Reply.List {
        try await self.contract.subscriptions.subscriptionEntitlements.list(subscriptionId: self.subscriptionId, query, headers)
    }
}
