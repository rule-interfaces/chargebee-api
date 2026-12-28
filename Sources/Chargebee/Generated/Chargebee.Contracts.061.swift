public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.Estimates {
    public struct UpdateSubscriptionForItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Estimates {
    public var updateSubscriptionForItems: Chargebee.Path.Estimates.UpdateSubscriptionForItems { .init(contract: contract) }
}

extension Chargebee.Path.Estimates.UpdateSubscriptionForItems {
    public func create(
        _ headers: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.CreateHeaders,
        _ request: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Reply.Create {
        try await self.contract.estimates.updateSubscriptionForItems.create(headers, request)
    }
}
