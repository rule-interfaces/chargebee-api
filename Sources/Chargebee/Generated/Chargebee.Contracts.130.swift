public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct Pc2MigrationItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var pc2MigrationItems: Chargebee.Path.Pc2MigrationItems { .init(contract: contract) }
}

extension Chargebee.Path.Pc2MigrationItems {
    public func list(
        _ query: ChargebeeContracts7.Pc2MigrationItems.Request.ListQuery,
        _ headers: ChargebeeContracts7.Pc2MigrationItems.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItems.Reply.List {
        try await self.contract.pc2MigrationItems.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts7.Pc2MigrationItems.Request.CreateHeaders,
        _ request: ChargebeeContracts7.Pc2MigrationItems.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItems.Reply.Create {
        try await self.contract.pc2MigrationItems.create(headers, request)
    }
}
