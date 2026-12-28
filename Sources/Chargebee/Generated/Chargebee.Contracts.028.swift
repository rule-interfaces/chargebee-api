public import Chargebee_Contracts_3
public import Chargebee_Types

extension Chargebee.Path.Invoices {
    public struct PaymentReferenceNumbers: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Invoices {
    public var paymentReferenceNumbers: Chargebee.Path.Invoices.PaymentReferenceNumbers { .init(contract: contract) }
}

extension Chargebee.Path.Invoices.PaymentReferenceNumbers {
    public func list(
        _ query: ChargebeeContracts3.Invoices.PaymentReferenceNumbers.Request.ListQuery,
        _ headers: ChargebeeContracts3.Invoices.PaymentReferenceNumbers.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.PaymentReferenceNumbers.Reply.List {
        try await self.contract.invoices.paymentReferenceNumbers.list(query, headers)
    }
}
