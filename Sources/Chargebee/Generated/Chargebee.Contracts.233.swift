public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path.Item {
    public struct ItemEntitlements: Sendable {
        package let contract: ChargebeeContracts.API
        package let itemId: String
    }
}

extension Chargebee.Path.Item {
    public var itemEntitlements: Chargebee.Path.Item.ItemEntitlements { .init(contract: contract, itemId: itemId) }
}

extension Chargebee.Path.Item.ItemEntitlements {
    public func list(
        _ query: ChargebeeContracts6.Items.ItemEntitlements.Request.ListQuery,
        _ headers: ChargebeeContracts6.Items.ItemEntitlements.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.ItemEntitlements.Reply.List {
        try await self.contract.items.itemEntitlements.list(itemId: self.itemId, query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts6.Items.ItemEntitlements.Request.CreateHeaders,
        _ request: ChargebeeContracts6.Items.ItemEntitlements.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.ItemEntitlements.Reply.Create {
        try await self.contract.items.itemEntitlements.create(itemId: self.itemId, headers, request)
    }
}
