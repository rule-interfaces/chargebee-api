public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path {
    public struct Orders: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var orders: Chargebee.Path.Orders { .init(contract: contract) }
}

extension Chargebee.Path.Orders {
    public func list(
        _ query: ChargebeeContracts4.Orders.Request.ListQuery,
        _ headers: ChargebeeContracts4.Orders.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.List {
        try await self.contract.orders.list(query, headers)
    }

    public func create(
        _ headers: ChargebeeContracts4.Orders.Request.CreateHeaders,
        _ request: ChargebeeContracts4.Orders.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Create {
        try await self.contract.orders.create(headers, request)
    }
}
