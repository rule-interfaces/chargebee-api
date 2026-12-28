public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path.Customer {
    public struct UpcomingInvoicesEstimate: Sendable {
        package let contract: ChargebeeContracts.API
        package let customerId: String
    }
}

extension Chargebee.Path.Customer {
    public var upcomingInvoicesEstimate: Chargebee.Path.Customer.UpcomingInvoicesEstimate { .init(contract: contract, customerId: customerId) }
}

extension Chargebee.Path.Customer.UpcomingInvoicesEstimate {
    public func get(
        _ query: ChargebeeContracts2.Customers.UpcomingInvoicesEstimate.Request.GetQuery,
        _ headers: ChargebeeContracts2.Customers.UpcomingInvoicesEstimate.Request.GetHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.UpcomingInvoicesEstimate.Reply.Get {
        try await self.contract.customers.upcomingInvoicesEstimate.get(customerId: self.customerId, query, headers)
    }
}
