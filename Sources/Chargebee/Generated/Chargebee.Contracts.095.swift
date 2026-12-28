public import Chargebee_Contracts_5
public import Chargebee_Types

extension Chargebee.Path.Exports {
    public struct Orders: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Exports {
    public var orders: Chargebee.Path.Exports.Orders { .init(contract: contract) }
}

extension Chargebee.Path.Exports.Orders {
    public func create(
        _ headers: ChargebeeContracts5.Exports.Orders.Request.CreateHeaders,
        _ request: ChargebeeContracts5.Exports.Orders.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Orders.Reply.Create {
        try await self.contract.exports.orders.create(headers, request)
    }
}
