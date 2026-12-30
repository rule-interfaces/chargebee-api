public import Chargebee_Calls_1
public import Chargebee_Calls_2
public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path.Invoice {
    public struct Payments: Sendable {
        package let contract: ChargebeeContracts.API
        package let invoiceId: String
    }
}

extension Chargebee.Path.Invoice {
    public var payments: Chargebee.Path.Invoice.Payments { .init(contract: contract, invoiceId: invoiceId) }
}

extension Chargebee.Path.Invoice.Payments {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Payments.Reply.List {
        try await self.contract.invoices.payments.list(
            invoiceId: self.invoiceId,
            ChargebeeContracts3.Invoices.Payments.Request.ListQuery(limit: limit, offset: offset),
            ChargebeeContracts3.Invoices.Payments.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
