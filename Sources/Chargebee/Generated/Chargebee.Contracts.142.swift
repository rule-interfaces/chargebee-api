public import Chargebee_Contracts_7
public import Chargebee_Types

extension Chargebee.Path {
    public struct InvoiceRetryContexts: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var invoiceRetryContexts: Chargebee.Path.InvoiceRetryContexts { .init(contract: contract) }
}

extension Chargebee.Path.InvoiceRetryContexts {
    public func list(
        _ query: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery,
        _ headers: ChargebeeContracts7.InvoiceRetryContexts.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.InvoiceRetryContexts.Reply.List {
        try await self.contract.invoiceRetryContexts.list(query, headers)
    }
}
