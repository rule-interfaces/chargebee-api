public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path {
    public struct LedgerAccountBalances: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var ledgerAccountBalances: Chargebee.Path.LedgerAccountBalances { .init(contract: contract) }
}

extension Chargebee.Path.LedgerAccountBalances {
    public func list(
        _ query: ChargebeeContracts8.LedgerAccountBalances.Request.ListQuery,
        _ headers: ChargebeeContracts8.LedgerAccountBalances.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.LedgerAccountBalances.Reply.List {
        try await self.contract.ledgerAccountBalances.list(query, headers)
    }
}
