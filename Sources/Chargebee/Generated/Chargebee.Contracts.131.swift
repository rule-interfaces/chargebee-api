public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path.Pc2MigrationItems {
    public struct ApplicableItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Pc2MigrationItems {
    public var applicableItems: Chargebee.Path.Pc2MigrationItems.ApplicableItems { .init(contract: contract) }
}

extension Chargebee.Path.Pc2MigrationItems.ApplicableItems {
    public func list(
        _ query: ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request.ListQuery,
        _ headers: ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Reply.List {
        try await self.contract.pc2MigrationItems.applicableItems.list(query, headers)
    }
}
