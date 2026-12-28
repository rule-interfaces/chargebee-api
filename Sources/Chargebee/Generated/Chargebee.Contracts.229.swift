public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path.Product {
    public struct Variants: Sendable {
        package let contract: ChargebeeContracts.API
        package let productId: String
    }
}

extension Chargebee.Path.Product {
    public var variants: Chargebee.Path.Product.Variants { .init(contract: contract, productId: productId) }
}

extension Chargebee.Path.Product.Variants {
    public func list(
        _ query: ChargebeeContracts6.Products.Variants.Request.ListQuery,
        _ headers: ChargebeeContracts6.Products.Variants.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Products.Variants.Reply.List {
        try await self.contract.products.variants.list(productId: self.productId, query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts6.Products.Variants.Request.CreateHeaders,
        _ request: ChargebeeContracts6.Products.Variants.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Products.Variants.Reply.Create {
        try await self.contract.products.variants.create(productId: self.productId, headers, request)
    }
}
