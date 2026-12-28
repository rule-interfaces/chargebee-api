public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Exports {
    public struct Items: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var items: Chargebee.Path.Exports.Items { .init(contract: contract) }
}

extension Chargebee.Path.Exports.Items {
    public func create(
        _ headers: ChargebeeContracts5.Exports.Items.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Exports.Items.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Items.Reply.Create {
        try await self.contract.exports.items.create(headers, request)
    }
}
