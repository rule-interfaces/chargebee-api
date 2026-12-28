public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Exports {
    public struct ItemPrices: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var itemPrices: Chargebee.Path.Exports.ItemPrices { .init(contract: contract) }
}

extension Chargebee.Path.Exports.ItemPrices {
    public func create(
        _ headers: ChargebeeContracts5.Exports.ItemPrices.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Exports.ItemPrices.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.ItemPrices.Reply.Create {
        try await self.contract.exports.itemPrices.create(headers, request)
    }
}
