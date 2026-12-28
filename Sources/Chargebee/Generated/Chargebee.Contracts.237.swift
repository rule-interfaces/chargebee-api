public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path.ItemPrice {
    public struct ApplicableItems: Sendable {
        package let contract: ChargebeeContracts.API
        package let itemPriceId: String
    }
}

extension Chargebee.Path.ItemPrice {
    public var applicableItems: Chargebee.Path.ItemPrice.ApplicableItems { .init(contract: contract, itemPriceId: itemPriceId) }
}

extension Chargebee.Path.ItemPrice.ApplicableItems {
    public func list(
        _ query: ChargebeeContracts6.ItemPrices.ApplicableItems.Request.ListQuery,
        _ headers: ChargebeeContracts6.ItemPrices.ApplicableItems.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.ApplicableItems.Reply.List {
        try await self.contract.itemPrices.applicableItems.list(itemPriceId: self.itemPriceId, query, headers)
    }
}
