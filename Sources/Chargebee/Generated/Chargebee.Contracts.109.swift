public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path {
    public struct PriceRamps: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var priceRamps: Chargebee.Path.PriceRamps { .init(contract: contract) }
}

extension Chargebee.Path.PriceRamps {
    public func list(
        _ query: ChargebeeContracts6.PriceRamps.Request.ListQuery,
        _ headers: ChargebeeContracts6.PriceRamps.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PriceRamps.Reply.List {
        try await self.contract.priceRamps.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts6.PriceRamps.Request.CreateHeaders,
        _ request: ChargebeeContracts6.PriceRamps.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PriceRamps.Reply.Create {
        try await self.contract.priceRamps.create(headers, request)
    }
}
