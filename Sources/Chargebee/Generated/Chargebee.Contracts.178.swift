public import Chargebee_Contracts_1
public import Chargebee_Types

extension Chargebee.Path.Subscription.SubscriptionEntitlements {
    public struct SetAvailability: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription.SubscriptionEntitlements {
    public var setAvailability: Chargebee.Path.Subscription.SubscriptionEntitlements.SetAvailability { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.SubscriptionEntitlements.SetAvailability {
    public func create(
        _ headers: ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Request.CreateHeaders,
        _ request: ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Reply.Create {
        try await self.contract.subscriptions.subscriptionEntitlements.setAvailability.create(subscriptionId: self.subscriptionId, headers, request)
    }
}
