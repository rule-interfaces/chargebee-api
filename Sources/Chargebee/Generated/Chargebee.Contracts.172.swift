public import Chargebee_Contracts_1
public import Chargebee_Types

extension Chargebee.Path.Subscription {
    public struct Discounts: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var discounts: Chargebee.Path.Subscription.Discounts { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.Discounts {
    public func list(
        _ query: ChargebeeContracts1.Subscriptions.Discounts.Request.ListQuery,
        _ headers: ChargebeeContracts1.Subscriptions.Discounts.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Discounts.Reply.List {
        try await self.contract.subscriptions.discounts.list(subscriptionId: self.subscriptionId, query, headers)
    }
}
