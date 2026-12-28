public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.Estimates {
    public struct CreateSubscriptionForItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Estimates {
    public var createSubscriptionForItems: Chargebee.Path.Estimates.CreateSubscriptionForItems { .init(contract: contract) }
}

extension Chargebee.Path.Estimates.CreateSubscriptionForItems {
    public func create(
        _ headers: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.CreateHeaders,
        _ request: ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Estimates.CreateSubscriptionForItems.Reply.Create {
        try await self.contract.estimates.createSubscriptionForItems.create(headers, request)
    }
}
