public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path {
    public struct ItemFamilies: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var itemFamilies: Chargebee.Path.ItemFamilies { .init(contract: contract) }
}

extension Chargebee.Path.ItemFamilies {
    public func list(
        _ query: ChargebeeContracts6.ItemFamilies.Request.ListQuery,
        _ headers: ChargebeeContracts6.ItemFamilies.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemFamilies.Reply.List {
        try await self.contract.itemFamilies.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts6.ItemFamilies.Request.CreateHeaders,
        _ request: ChargebeeContracts6.ItemFamilies.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemFamilies.Reply.Create {
        try await self.contract.itemFamilies.create(headers, request)
    }
}
