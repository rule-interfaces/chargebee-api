public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path.Purchases {
    public struct Estimate: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Purchases {
    public var estimate: Chargebee.Path.Purchases.Estimate { .init(contract: contract) }
}

extension Chargebee.Path.Purchases.Estimate {
    public func create(
        _ headers: ChargebeeContracts7.Purchases.Estimate.Request.CreateHeaders,
        _ request: ChargebeeContracts7.Purchases.Estimate.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Purchases.Estimate.Reply.Create {
        try await self.contract.purchases.estimate.create(headers, request)
    }
}
