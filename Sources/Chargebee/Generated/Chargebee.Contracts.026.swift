public import Chargebee_Contracts_3
public import Chargebee_Types

extension Chargebee.Path.Invoices {
    public struct CreateForChargeItemsAndCharges: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Invoices {
    public var createForChargeItemsAndCharges: Chargebee.Path.Invoices.CreateForChargeItemsAndCharges { .init(contract: contract) }
}

extension Chargebee.Path.Invoices.CreateForChargeItemsAndCharges {
    public func create(
        _ headers: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.CreateHeaders,
        _ request: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges.Reply.Create {
        try await self.contract.invoices.createForChargeItemsAndCharges.create(headers, request)
    }
}
