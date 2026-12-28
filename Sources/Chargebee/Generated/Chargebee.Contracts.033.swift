public import Chargebee_Contracts_3
public import Chargebee_Types

extension Chargebee.Path.UnbilledCharges {
    public struct InvoiceNowEstimate: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.UnbilledCharges {
    public var invoiceNowEstimate: Chargebee.Path.UnbilledCharges.InvoiceNowEstimate { .init(contract: contract) }
}

extension Chargebee.Path.UnbilledCharges.InvoiceNowEstimate {
    public func create(
        _ headers: ChargebeeContracts3.UnbilledCharges.InvoiceNowEstimate.Request.CreateHeaders,
        _ request: ChargebeeContracts3.UnbilledCharges.InvoiceNowEstimate.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.UnbilledCharges.InvoiceNowEstimate.Reply.Create {
        try await self.contract.unbilledCharges.invoiceNowEstimate.create(headers, request)
    }
}
