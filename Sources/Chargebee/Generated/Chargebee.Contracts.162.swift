public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path.LedgerOperations {
    public struct Capture: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.LedgerOperations {
    public var capture: Chargebee.Path.LedgerOperations.Capture { .init(contract: contract) }
}

extension Chargebee.Path.LedgerOperations.Capture {
    public func create(
        _ headers: ChargebeeContracts8.LedgerOperations.Capture.Request.CreateHeaders,
        _ request: ChargebeeContracts8.LedgerOperations.Capture.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.LedgerOperations.Capture.Reply.Create {
        try await self.contract.ledgerOperations.capture.create(headers, request)
    }
}
