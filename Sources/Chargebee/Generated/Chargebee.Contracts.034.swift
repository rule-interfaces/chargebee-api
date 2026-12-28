public import Chargebee_Contracts_3
public import Chargebee_Types

extension Chargebee.Path.UnbilledCharges {
    public struct InvoiceUnbilledCharges: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.UnbilledCharges {
    public var invoiceUnbilledCharges: Chargebee.Path.UnbilledCharges.InvoiceUnbilledCharges { .init(contract: contract) }
}

extension Chargebee.Path.UnbilledCharges.InvoiceUnbilledCharges {
    public func create(
        _ headers: ChargebeeContracts3.UnbilledCharges.InvoiceUnbilledCharges.Request.CreateHeaders,
        _ request: ChargebeeContracts3.UnbilledCharges.InvoiceUnbilledCharges.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.UnbilledCharges.InvoiceUnbilledCharges.Reply.Create {
        try await self.contract.unbilledCharges.invoiceUnbilledCharges.create(headers, request)
    }
}
