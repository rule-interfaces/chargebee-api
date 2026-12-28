public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path.Customers {
    public struct Move: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Customers {
    public var move: Chargebee.Path.Customers.Move { .init(contract: contract) }
}

extension Chargebee.Path.Customers.Move {
    public func create(
        _ headers: ChargebeeContracts2.Customers.Move.Request.CreateHeaders,
        _ request: ChargebeeContracts2.Customers.Move.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Move.Reply.Create {
        try await self.contract.customers.move.create(headers, request)
    }
}
