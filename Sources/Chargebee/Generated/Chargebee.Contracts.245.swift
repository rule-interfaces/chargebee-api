public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct NonSubscription: Sendable {
        package let contract: ChargebeeContracts.API
        package let nonSubscriptionAppId: String
    }
}

extension Chargebee.Path {
    public func nonSubscription(_ nonSubscriptionAppId: String) -> Chargebee.Path.NonSubscription { .init(contract: contract, nonSubscriptionAppId: nonSubscriptionAppId) }
}

extension Chargebee.Path.NonSubscription {
    public func oneTimePurchase(
        _ headers: ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchaseHeaders,
        _ request: ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchase
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.NonSubscriptions.Reply.OneTimePurchase {
        try await self.contract.nonSubscriptions.oneTimePurchase(nonSubscriptionAppId: self.nonSubscriptionAppId, headers, request)
    }
}
