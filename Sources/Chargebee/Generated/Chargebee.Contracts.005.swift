public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path.Customers {
    public struct Merge: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Customers {
    public var merge: Chargebee.Path.Customers.Merge { .init(contract: contract) }
}

extension Chargebee.Path.Customers.Merge {
    public func create(
        _ headers: ChargebeeContracts2.Customers.Merge.Request.CreateHeaders,
        _ request: ChargebeeContracts2.Customers.Merge.Request.Create
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Merge.Reply.Create {
        try await self.contract.customers.merge.create(headers, request)
    }
}
