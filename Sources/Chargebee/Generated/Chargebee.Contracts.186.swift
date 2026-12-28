public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path.Customer {
    public struct Contacts: Sendable {
        package let contract: ChargebeeContracts.API
        package let customerId: String
    }
}

extension Chargebee.Path.Customer {
    public var contacts: Chargebee.Path.Customer.Contacts { .init(contract: contract, customerId: customerId) }
}

extension Chargebee.Path.Customer.Contacts {
    public func list(
        _ query: ChargebeeContracts2.Customers.Contacts.Request.ListQuery,
        _ headers: ChargebeeContracts2.Customers.Contacts.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.Contacts.Reply.List {
        try await self.contract.customers.contacts.list(customerId: self.customerId, query, headers)
    }
}
