public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Exports {
    public struct ItemFamilies: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var itemFamilies: Chargebee.Path.Exports.ItemFamilies { .init(contract: contract) }
}

extension Chargebee.Path.Exports.ItemFamilies {
    public func create(
        _ headers: ChargebeeContracts5.Exports.ItemFamilies.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Exports.ItemFamilies.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.ItemFamilies.Reply.Create {
        try await self.contract.exports.itemFamilies.create(headers, request)
    }
}
