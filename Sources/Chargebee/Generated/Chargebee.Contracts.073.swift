public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path {
    public struct Events: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var events: Chargebee.Path.Events { .init(contract: contract) }
}

extension Chargebee.Path.Events {
    public func list(
        _ query: ChargebeeContracts5.Events.Request.ListQuery,
        _ headers: ChargebeeContracts5.Events.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Events.Reply.List {
        try await self.contract.events.list(query, headers)
    }
}
