public import Chargebee_Contracts_1
public import Chargebee_Types

extension Chargebee.Path.Subscription {
    public struct CreditRates: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var creditRates: Chargebee.Path.Subscription.CreditRates { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.CreditRates {
    public func list(
        _ query: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery,
        _ headers: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.CreditRates.Reply.List {
        try await self.contract.subscriptions.creditRates.list(subscriptionId: self.subscriptionId, query, headers)
    }
}
