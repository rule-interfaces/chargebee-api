public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path.LedgerOperations {
    public struct Authorize: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.LedgerOperations {
    public var authorize: Chargebee.Path.LedgerOperations.Authorize { .init(contract: contract) }
}

extension Chargebee.Path.LedgerOperations.Authorize {
    public func create(
        _ headers: ChargebeeContracts8.LedgerOperations.Authorize.Request.CreateHeaders,
        _ request: ChargebeeContracts8.LedgerOperations.Authorize.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.LedgerOperations.Authorize.Reply.Create {
        try await self.contract.ledgerOperations.authorize.create(headers, request)
    }
}
