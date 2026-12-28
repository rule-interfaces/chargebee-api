public import Chargebee_Contracts_8
public import Chargebee_Types

extension Chargebee.Path.LedgerOperations {
    public struct ReleaseAuthorization: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.LedgerOperations {
    public var releaseAuthorization: Chargebee.Path.LedgerOperations.ReleaseAuthorization { .init(contract: contract) }
}

extension Chargebee.Path.LedgerOperations.ReleaseAuthorization {
    public func create(
        _ headers: ChargebeeContracts8.LedgerOperations.ReleaseAuthorization.Request.CreateHeaders,
        _ request: ChargebeeContracts8.LedgerOperations.ReleaseAuthorization.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts8.LedgerOperations.ReleaseAuthorization.Reply.Create {
        try await self.contract.ledgerOperations.releaseAuthorization.create(headers, request)
    }
}
