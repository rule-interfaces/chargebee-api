public import Chargebee_Contracts_3
public import Chargebee_Types

extension Chargebee.Path.Invoice {
    public struct Payments: Sendable {
        package let contract: ChargebeeContracts.API
        package let invoiceId: String
    }
}

extension Chargebee.Path.Invoice {
    public var payments: Chargebee.Path.Invoice.Payments { .init(contract: contract, invoiceId: invoiceId) }
}

extension Chargebee.Path.Invoice.Payments {
    public func list(
        _ query: ChargebeeContracts3.Invoices.Payments.Request.ListQuery,
        _ headers: ChargebeeContracts3.Invoices.Payments.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Payments.Reply.List {
        try await self.contract.invoices.payments.list(invoiceId: self.invoiceId, query, headers)
    }
}
