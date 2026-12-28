public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path.LedgerOperations {
    public struct Allocate: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.LedgerOperations {
    public var allocate: Chargebee.Path.LedgerOperations.Allocate { .init(contract: contract) }
}

extension Chargebee.Path.LedgerOperations.Allocate {
    public func create(
        _ headers: ChargebeeContracts8.LedgerOperations.Allocate.Request.CreateHeaders,
        _ request: ChargebeeContracts8.LedgerOperations.Allocate.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.LedgerOperations.Allocate.Reply.Create {
        try await self.contract.ledgerOperations.allocate.create(headers, request)
    }
}
