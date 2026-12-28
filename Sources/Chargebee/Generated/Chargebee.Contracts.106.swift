public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path {
    public struct PriceVariants: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var priceVariants: Chargebee.Path.PriceVariants { .init(contract: contract) }
}

extension Chargebee.Path.PriceVariants {
    public func list(
        _ query: ChargebeeContracts6.PriceVariants.Request.ListQuery,
        _ headers: ChargebeeContracts6.PriceVariants.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PriceVariants.Reply.List {
        try await self.contract.priceVariants.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts6.PriceVariants.Request.CreateHeaders,
        _ request: ChargebeeContracts6.PriceVariants.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PriceVariants.Reply.Create {
        try await self.contract.priceVariants.create(headers, request)
    }
}
