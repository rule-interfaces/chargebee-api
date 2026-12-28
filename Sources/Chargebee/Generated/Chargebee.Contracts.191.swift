public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path.Customer {
    public struct CustomerEntitlements: Sendable {
        package let contract: ChargebeeContracts.API
        package let customerId: String
    }
}

extension Chargebee.Path.Customer {
    public var customerEntitlements: Chargebee.Path.Customer.CustomerEntitlements { .init(contract: contract, customerId: customerId) }
}

extension Chargebee.Path.Customer.CustomerEntitlements {
    public func list(
        _ query: ChargebeeContracts2.Customers.CustomerEntitlements.Request.ListQuery,
        _ headers: ChargebeeContracts2.Customers.CustomerEntitlements.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.CustomerEntitlements.Reply.List {
        try await self.contract.customers.customerEntitlements.list(customerId: self.customerId, query, headers)
    }
}
