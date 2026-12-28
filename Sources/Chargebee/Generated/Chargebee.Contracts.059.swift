public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.Estimates {
    public struct CreateInvoiceForItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Estimates {
    public var createInvoiceForItems: Chargebee.Path.Estimates.CreateInvoiceForItems { .init(contract: contract) }
}

extension Chargebee.Path.Estimates.CreateInvoiceForItems {
    public func create(
        _ headers: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.CreateHeaders,
        _ request: ChargebeeContracts4.Estimates.CreateInvoiceForItems.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Estimates.CreateInvoiceForItems.Reply.Create {
        try await self.contract.estimates.createInvoiceForItems.create(headers, request)
    }
}
