public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct Pc2MigrationItemFamilies: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var pc2MigrationItemFamilies: Chargebee.Path.Pc2MigrationItemFamilies { .init(contract: contract) }
}

extension Chargebee.Path.Pc2MigrationItemFamilies {
    public func list(
        _ query: ChargebeeContracts7.Pc2MigrationItemFamilies.Request.ListQuery,
        _ headers: ChargebeeContracts7.Pc2MigrationItemFamilies.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItemFamilies.Reply.List {
        try await self.contract.pc2MigrationItemFamilies.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts7.Pc2MigrationItemFamilies.Request.CreateHeaders,
        _ request: ChargebeeContracts7.Pc2MigrationItemFamilies.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItemFamilies.Reply.Create {
        try await self.contract.pc2MigrationItemFamilies.create(headers, request)
    }
}
