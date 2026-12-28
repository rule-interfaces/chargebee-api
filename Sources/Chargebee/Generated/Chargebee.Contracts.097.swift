public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Exports {
    public struct Subscriptions: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var subscriptions: Chargebee.Path.Exports.Subscriptions { .init(contract: contract) }
}

extension Chargebee.Path.Exports.Subscriptions {
    public func create(
        _ headers: ChargebeeContracts5.Exports.Subscriptions.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Exports.Subscriptions.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Subscriptions.Reply.Create {
        try await self.contract.exports.subscriptions.create(headers, request)
    }
}
