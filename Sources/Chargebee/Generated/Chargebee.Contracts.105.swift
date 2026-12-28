public import Chargebee_Contracts_6
public import Chargebee_Types

extension Chargebee.Path {
    public struct Items: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var items: Chargebee.Path.Items { .init(contract: contract) }
}

extension Chargebee.Path.Items {
    public func list(
        _ query: ChargebeeContracts6.Items.Request.ListQuery,
        _ headers: ChargebeeContracts6.Items.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.Reply.List {
        try await self.contract.items.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts6.Items.Request.CreateHeaders,
        _ request: ChargebeeContracts6.Items.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.Reply.Create {
        try await self.contract.items.create(headers, request)
    }
}
