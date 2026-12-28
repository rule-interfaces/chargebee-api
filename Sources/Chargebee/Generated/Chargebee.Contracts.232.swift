public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path.Item {
    public struct AttachedItems: Sendable {
        package let contract: ChargebeeContracts.API
        package let itemId: String
    }
}

extension Chargebee.Path.Item {
    public var attachedItems: Chargebee.Path.Item.AttachedItems { .init(contract: contract, itemId: itemId) }
}

extension Chargebee.Path.Item.AttachedItems {
    public func list(
        _ query: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery,
        _ headers: ChargebeeContracts6.Items.AttachedItems.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.AttachedItems.Reply.List {
        try await self.contract.items.attachedItems.list(itemId: self.itemId, query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts6.Items.AttachedItems.Request.CreateHeaders,
        _ request: ChargebeeContracts6.Items.AttachedItems.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.AttachedItems.Reply.Create {
        try await self.contract.items.attachedItems.create(itemId: self.itemId, headers, request)
    }
}
