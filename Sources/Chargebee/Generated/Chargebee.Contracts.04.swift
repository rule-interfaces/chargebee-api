public import Chargebee_Calls_1
public import Chargebee_Calls_2
public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path.Invoice {
    public struct PaymentVouchers: Sendable {
        package let contract: ChargebeeContracts.API
        package let invoiceId: String
    }
}

extension Chargebee.Path.Invoice {
    public var paymentVouchers: Chargebee.Path.Invoice.PaymentVouchers { .init(contract: contract, invoiceId: invoiceId) }
}

extension Chargebee.Path.Invoice.PaymentVouchers {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        status: ChargebeeContracts3.Invoices.PaymentVouchers.Request.ListQuery.Status? = nil,
        sortBy: ChargebeeContracts3.Invoices.PaymentVouchers.Request.ListQuery.SortBy? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.PaymentVouchers.Reply.List {
        try await self.contract.invoices.paymentVouchers.list(
            invoiceId: self.invoiceId,
            ChargebeeContracts3.Invoices.PaymentVouchers.Request.ListQuery(limit: limit, offset: offset, status: status, sortBy: sortBy),
            ChargebeeContracts3.Invoices.PaymentVouchers.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
