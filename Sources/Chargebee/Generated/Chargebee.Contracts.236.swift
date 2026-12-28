public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path.ItemPrice {
    public struct ApplicableItemPrices: Sendable {
        package let contract: ChargebeeContracts.API
        package let itemPriceId: String
    }
}

extension Chargebee.Path.ItemPrice {
    public var applicableItemPrices: Chargebee.Path.ItemPrice.ApplicableItemPrices { .init(contract: contract, itemPriceId: itemPriceId) }
}

extension Chargebee.Path.ItemPrice.ApplicableItemPrices {
    public func list(
        _ query: ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListQuery,
        _ headers: ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Reply.List {
        try await self.contract.itemPrices.applicableItemPrices.list(itemPriceId: self.itemPriceId, query, headers)
    }
}
