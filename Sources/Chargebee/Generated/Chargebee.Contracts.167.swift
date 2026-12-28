public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path {
    public struct LedgerEntries: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var ledgerEntries: Chargebee.Path.LedgerEntries { .init(contract: contract) }
}

extension Chargebee.Path.LedgerEntries {
    public func list(
        _ query: ChargebeeContracts8.LedgerEntries.Request.ListQuery,
        _ headers: ChargebeeContracts8.LedgerEntries.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.LedgerEntries.Reply.List {
        try await self.contract.ledgerEntries.list(query, headers)
    }
}
