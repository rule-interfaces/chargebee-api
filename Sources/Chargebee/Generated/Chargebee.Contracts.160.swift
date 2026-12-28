public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path {
    public struct LedgerOperations: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var ledgerOperations: Chargebee.Path.LedgerOperations { .init(contract: contract) }
}

extension Chargebee.Path.LedgerOperations {
    public func list(
        _ query: ChargebeeContracts8.LedgerOperations.Request.ListQuery,
        _ headers: ChargebeeContracts8.LedgerOperations.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.LedgerOperations.Reply.List {
        try await self.contract.ledgerOperations.list(query, headers)
    }
}
