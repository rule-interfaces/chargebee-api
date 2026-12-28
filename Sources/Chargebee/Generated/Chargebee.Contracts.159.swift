public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path.LedgerAccountBalances {
    public struct UpdateOverdraftLimit: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.LedgerAccountBalances {
    public var updateOverdraftLimit: Chargebee.Path.LedgerAccountBalances.UpdateOverdraftLimit { .init(contract: contract) }
}

extension Chargebee.Path.LedgerAccountBalances.UpdateOverdraftLimit {
    public func create(
        _ headers: ChargebeeContracts8.LedgerAccountBalances.UpdateOverdraftLimit.Request.CreateHeaders,
        _ request: ChargebeeContracts8.LedgerAccountBalances.UpdateOverdraftLimit.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.LedgerAccountBalances.UpdateOverdraftLimit.Reply.Create {
        try await self.contract.ledgerAccountBalances.updateOverdraftLimit.create(headers, request)
    }
}
