public import Chargebee_Contracts_2
public import Chargebee_Types

extension Chargebee.Path.Customer {
    public struct PaymentVouchers: Sendable {
        package let contract: ChargebeeContracts.API
        package let customerId: String
    }
}

extension Chargebee.Path.Customer {
    public var paymentVouchers: Chargebee.Path.Customer.PaymentVouchers { .init(contract: contract, customerId: customerId) }
}

extension Chargebee.Path.Customer.PaymentVouchers {
    public func list(
        _ query: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery,
        _ headers: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.PaymentVouchers.Reply.List {
        try await self.contract.customers.paymentVouchers.list(customerId: self.customerId, query, headers)
    }
}
