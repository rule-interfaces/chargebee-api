public import Chargebee_Contracts_1
public import Chargebee_Types

extension Chargebee.Path.Subscription {
    public struct RenewalEstimate: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var renewalEstimate: Chargebee.Path.Subscription.RenewalEstimate { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.RenewalEstimate {
    public func get(
        _ query: ChargebeeContracts1.Subscriptions.RenewalEstimate.Request.GetQuery,
        _ headers: ChargebeeContracts1.Subscriptions.RenewalEstimate.Request.GetHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.RenewalEstimate.Reply.Get {
        try await self.contract.subscriptions.renewalEstimate.get(subscriptionId: self.subscriptionId, query, headers)
    }
}
