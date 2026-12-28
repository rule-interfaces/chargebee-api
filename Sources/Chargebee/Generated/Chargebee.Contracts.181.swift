public import Chargebee_Contracts_1
public import Chargebee_Types

extension Chargebee.Path.Subscription {
    public struct UsageCharges: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var usageCharges: Chargebee.Path.Subscription.UsageCharges { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.UsageCharges {
    public func list(
        _ query: ChargebeeContracts1.Subscriptions.UsageCharges.Request.ListQuery,
        _ headers: ChargebeeContracts1.Subscriptions.UsageCharges.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.UsageCharges.Reply.List {
        try await self.contract.subscriptions.usageCharges.list(subscriptionId: self.subscriptionId, query, headers)
    }
}
