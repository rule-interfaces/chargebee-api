public import Chargebee_Contracts_1
public import Chargebee_Types

extension Chargebee.Path.Subscription {
    public struct EntitlementOverrides: Sendable {
        package let contract: ChargebeeContracts.API
        package let subscriptionId: String
    }
}

extension Chargebee.Path.Subscription {
    public var entitlementOverrides: Chargebee.Path.Subscription.EntitlementOverrides { .init(contract: contract, subscriptionId: subscriptionId) }
}

extension Chargebee.Path.Subscription.EntitlementOverrides {
    public func list(
        _ query: ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.ListQuery,
        _ headers: ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.EntitlementOverrides.Reply.List {
        try await self.contract.subscriptions.entitlementOverrides.list(subscriptionId: self.subscriptionId, query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.CreateHeaders,
        _ request: ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.EntitlementOverrides.Reply.Create {
        try await self.contract.subscriptions.entitlementOverrides.create(subscriptionId: self.subscriptionId, headers, request)
    }
}
