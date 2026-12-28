public import Chargebee_Contracts_3
public import Chargebee_Types

extension Chargebee.Path.Invoices {
    public struct ImportInvoice: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Invoices {
    public var importInvoice: Chargebee.Path.Invoices.ImportInvoice { .init(contract: contract) }
}

extension Chargebee.Path.Invoices.ImportInvoice {
    public func create(
        _ headers: ChargebeeContracts3.Invoices.ImportInvoice.Request.CreateHeaders,
        _ request: ChargebeeContracts3.Invoices.ImportInvoice.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.ImportInvoice.Reply.Create {
        try await self.contract.invoices.importInvoice.create(headers, request)
    }
}
