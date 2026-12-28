public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path.Customer {
    public struct Hierarchy: Sendable {
        package let contract: ChargebeeContracts.API
        package let customerId: String
    }
}

extension Chargebee.Path.Customer {
    public var hierarchy: Chargebee.Path.Customer.Hierarchy { .init(contract: contract, customerId: customerId) }
}

extension Chargebee.Path.Customer.Hierarchy {
    public func get(
        _ query: ChargebeeContracts2.Customers.Hierarchy.Request.GetQuery,
        _ headers: ChargebeeContracts2.Customers.Hierarchy.Request.GetHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Hierarchy.Reply.Get {
        try await self.contract.customers.hierarchy.get(customerId: self.customerId, query, headers)
    }
}
