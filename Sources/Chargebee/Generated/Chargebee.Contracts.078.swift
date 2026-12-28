public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.ResourceMigrations {
    public struct RetrieveLatest: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.ResourceMigrations {
    public var retrieveLatest: Chargebee.Path.ResourceMigrations.RetrieveLatest { .init(contract: contract) }
}

extension Chargebee.Path.ResourceMigrations.RetrieveLatest {
    public func get(
        _ query: ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Request.GetQuery,
        _ headers: ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Request.GetHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Reply.Get {
        try await self.contract.resourceMigrations.retrieveLatest.get(query, headers)
    }
}
