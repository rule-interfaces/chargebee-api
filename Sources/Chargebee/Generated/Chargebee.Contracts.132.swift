public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct Pc2MigrationItemPrices: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var pc2MigrationItemPrices: Chargebee.Path.Pc2MigrationItemPrices { .init(contract: contract) }
}

extension Chargebee.Path.Pc2MigrationItemPrices {
    public func list(
        _ query: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery,
        _ headers: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItemPrices.Reply.List {
        try await self.contract.pc2MigrationItemPrices.list(query, headers)
    }
}
