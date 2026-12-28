public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path.Customer {
    public struct EmailLogs: Sendable {
        package let contract: ChargebeeContracts.API
        package let customerId: String
    }
}

extension Chargebee.Path.Customer {
    public var emailLogs: Chargebee.Path.Customer.EmailLogs { .init(contract: contract, customerId: customerId) }
}

extension Chargebee.Path.Customer.EmailLogs {
    public func list(
        _ query: ChargebeeContracts2.Customers.EmailLogs.Request.ListQuery,
        _ headers: ChargebeeContracts2.Customers.EmailLogs.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.EmailLogs.Reply.List {
        try await self.contract.customers.emailLogs.list(customerId: self.customerId, query, headers)
    }
}
