public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path {
    public struct ItemPrices: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var itemPrices: Chargebee.Path.ItemPrices { .init(contract: contract) }
}

extension Chargebee.Path.ItemPrices {
    public func list(
        _ query: ChargebeeContracts6.ItemPrices.Request.ListQuery,
        _ headers: ChargebeeContracts6.ItemPrices.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.Reply.List {
        try await self.contract.itemPrices.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts6.ItemPrices.Request.CreateHeaders,
        _ request: ChargebeeContracts6.ItemPrices.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.Reply.Create {
        try await self.contract.itemPrices.create(headers, request)
    }
}
