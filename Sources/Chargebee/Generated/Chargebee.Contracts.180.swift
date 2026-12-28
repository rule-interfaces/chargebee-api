public import Chargebee_Contracts_1
public import Chargebee_Types

extension Chargebee.Path.Subscription {
    public struct UsageSummary: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var usageSummary: Chargebee.Path.Subscription.UsageSummary { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.UsageSummary {
    public func list(
        _ query: ChargebeeContracts1.Subscriptions.UsageSummary.Request.ListQuery,
        _ headers: ChargebeeContracts1.Subscriptions.UsageSummary.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.UsageSummary.Reply.List {
        try await self.contract.subscriptions.usageSummary.list(subscriptionId: self.subscriptionId, query, headers)
    }
}
