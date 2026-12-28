public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct Purchases: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var purchases: Chargebee.Path.Purchases { .init(contract: contract) }
}

extension Chargebee.Path.Purchases {
    public func create(
        _ headers: ChargebeeContracts7.Purchases.Request.CreateHeaders,
        _ request: ChargebeeContracts7.Purchases.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Purchases.Reply.Create {
        try await self.contract.purchases.create(headers, request)
    }
}
