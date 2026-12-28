public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path {
    public struct AttachedItem: Sendable {
        package let contract: ChargebeeContracts.API
        package let attachedItemId: String
    }
}

extension Chargebee.Path {
    public func attachedItem(_ attachedItemId: String) -> Chargebee.Path.AttachedItem { .init(contract: contract, attachedItemId: attachedItemId) }
}

extension Chargebee.Path.AttachedItem {
    public func get(
        _ query: ChargebeeContracts6.AttachedItems.Request.GetQuery,
        _ headers: ChargebeeContracts6.AttachedItems.Request.GetHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.AttachedItems.Reply.Get {
        try await self.contract.attachedItems.get(attachedItemId: self.attachedItemId, query, headers)
    }

    public func update(
        _ headers: ChargebeeContracts6.AttachedItems.Request.UpdateHeaders,
        _ request: ChargebeeContracts6.AttachedItems.Request.Update
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.AttachedItems.Reply.Update {
        try await self.contract.attachedItems.update(attachedItemId: self.attachedItemId, headers, request)
    }

    public func delete(
        _ headers: ChargebeeContracts6.AttachedItems.Request.DeleteHeaders,
        _ request: ChargebeeContracts6.AttachedItems.Request.Delete
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.AttachedItems.Reply.Delete {
        try await self.contract.attachedItems.delete(attachedItemId: self.attachedItemId, headers, request)
    }
}
