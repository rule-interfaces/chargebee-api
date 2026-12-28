public import Chargebee_Contracts_1
public import Chargebee_Types

extension Chargebee {
    public struct Path: Sendable {
        package let contract: ChargebeeContracts.API

        public init(_ api: ChargebeeContracts.API) { contract = api }
    }
}

extension Chargebee.Path {
    public struct Subscriptions: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var subscriptions: Chargebee.Path.Subscriptions { .init(contract: contract) }
}

extension Chargebee.Path.Subscriptions {
    public func list(
        _ query: ChargebeeContracts1.Subscriptions.Request.ListQuery,
        _ headers: ChargebeeContracts1.Subscriptions.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.Reply.List {
        try await self.contract.subscriptions.list(query, headers)
    }
}
