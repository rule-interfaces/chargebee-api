public import Chargebee_Calls_1
public import Chargebee_Contracts_2
public import Coder
public import Email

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
        limit: Int32? = nil,
        offset: String? = nil,
        status: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.Status? = nil,
        sortBy: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.PaymentVouchers.Reply.List {
        try await self.contract.customers.paymentVouchers.list(
            customerId: self.customerId,
            ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery(limit: limit, offset: offset, status: status, sortBy: sortBy),
            ChargebeeContracts2.Customers.PaymentVouchers.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
