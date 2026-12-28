public import Chargebee_Contracts_4
public import Chargebee_Types

extension Chargebee.Path.Orders {
    public struct ImportOrder: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Orders {
    public var importOrder: Chargebee.Path.Orders.ImportOrder { .init(contract: contract) }
}

extension Chargebee.Path.Orders.ImportOrder {
    public func create(
        _ headers: ChargebeeContracts4.Orders.ImportOrder.Request.CreateHeaders,
        _ request: ChargebeeContracts4.Orders.ImportOrder.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.ImportOrder.Reply.Create {
        try await self.contract.orders.importOrder.create(headers, request)
    }
}
