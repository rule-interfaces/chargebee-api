public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Exports {
    public struct DeferredRevenue: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var deferredRevenue: Chargebee.Path.Exports.DeferredRevenue { .init(contract: contract) }
}

extension Chargebee.Path.Exports.DeferredRevenue {
    public func create(
        _ headers: ChargebeeContracts5.Exports.DeferredRevenue.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Exports.DeferredRevenue.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.DeferredRevenue.Reply.Create {
        try await self.contract.exports.deferredRevenue.create(headers, request)
    }
}
