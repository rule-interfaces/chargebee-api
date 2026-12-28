public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path.LedgerOperations {
    public struct CaptureAuthorization: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.LedgerOperations {
    public var captureAuthorization: Chargebee.Path.LedgerOperations.CaptureAuthorization { .init(contract: contract) }
}

extension Chargebee.Path.LedgerOperations.CaptureAuthorization {
    public func create(
        _ headers: ChargebeeContracts8.LedgerOperations.CaptureAuthorization.Request.CreateHeaders,
        _ request: ChargebeeContracts8.LedgerOperations.CaptureAuthorization.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.LedgerOperations.CaptureAuthorization.Reply.Create {
        try await self.contract.ledgerOperations.captureAuthorization.create(headers, request)
    }
}
