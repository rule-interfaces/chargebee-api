public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path {
    public struct Customers: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var customers: Chargebee.Path.Customers { .init(contract: contract) }
}

extension Chargebee.Path.Customers {
    public func list(
        _ query: ChargebeeContracts2.Customers.Request.ListQuery,
        _ headers: ChargebeeContracts2.Customers.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.List {
        try await self.contract.customers.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts2.Customers.Request.CreateHeaders,
        _ request: ChargebeeContracts2.Customers.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Reply.Create {
        try await self.contract.customers.create(headers, request)
    }
}
