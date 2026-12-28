public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Exports {
    public struct AttachedItems: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var attachedItems: Chargebee.Path.Exports.AttachedItems { .init(contract: contract) }
}

extension Chargebee.Path.Exports.AttachedItems {
    public func create(
        _ headers: ChargebeeContracts5.Exports.AttachedItems.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Exports.AttachedItems.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.AttachedItems.Reply.Create {
        try await self.contract.exports.attachedItems.create(headers, request)
    }
}
