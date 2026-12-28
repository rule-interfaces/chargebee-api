public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path {
    public struct Products: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var products: Chargebee.Path.Products { .init(contract: contract) }
}

extension Chargebee.Path.Products {
    public func list(
        _ query: ChargebeeContracts6.Products.Request.ListQuery,
        _ headers: ChargebeeContracts6.Products.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Products.Reply.List {
        try await self.contract.products.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts6.Products.Request.CreateHeaders,
        _ request: ChargebeeContracts6.Products.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Products.Reply.Create {
        try await self.contract.products.create(headers, request)
    }
}
