public import Chargebee_Contracts_1
public import Chargebee_Types

extension Chargebee.Path.Subscription {
    public struct Usages: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var usages: Chargebee.Path.Subscription.Usages { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.Usages {
    public func get(
        _ query: ChargebeeContracts1.Subscriptions.Usages.Request.GetQuery,
        _ headers: ChargebeeContracts1.Subscriptions.Usages.Request.GetHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Usages.Reply.Get {
        try await self.contract.subscriptions.usages.get(subscriptionId: self.subscriptionId, query, headers)
    }

    public func update(
        _ headers: ChargebeeContracts1.Subscriptions.Usages.Request.UpdateHeaders,
        _ request: ChargebeeContracts1.Subscriptions.Usages.Request.Update
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Usages.Reply.Update {
        try await self.contract.subscriptions.usages.update(subscriptionId: self.subscriptionId, headers, request)
    }
}
