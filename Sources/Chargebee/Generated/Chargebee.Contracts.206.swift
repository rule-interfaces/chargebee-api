public import Chargebee_Contracts_3
public import Chargebee_Types

extension Chargebee.Path.Invoice {
    public struct PaymentVouchers: Sendable {
        package let contract: ChargebeeContracts.API
        package let invoiceId: String
    }
}

extension Chargebee.Path.Invoice {
    public var paymentVouchers: Chargebee.Path.Invoice.PaymentVouchers { .init(contract: contract, invoiceId: invoiceId) }
}

extension Chargebee.Path.Invoice.PaymentVouchers {
    public func list(
        _ query: ChargebeeContracts3.Invoices.PaymentVouchers.Request.ListQuery,
        _ headers: ChargebeeContracts3.Invoices.PaymentVouchers.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.PaymentVouchers.Reply.List {
        try await self.contract.invoices.paymentVouchers.list(invoiceId: self.invoiceId, query, headers)
    }
}
