public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.Quotes {
    public struct CreateForChargeItemsAndCharges: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Quotes {
    public var createForChargeItemsAndCharges: Chargebee.Path.Quotes.CreateForChargeItemsAndCharges { .init(contract: contract) }
}

extension Chargebee.Path.Quotes.CreateForChargeItemsAndCharges {
    public func create(
        _ headers: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.CreateHeaders,
        _ request: ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.CreateForChargeItemsAndCharges.Reply.Create {
        try await self.contract.quotes.createForChargeItemsAndCharges.create(headers, request)
    }
}
