public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path.Invoices {
    public struct PaymentReferenceNumbers: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path.Invoices {
    public var paymentReferenceNumbers: Chargebee.Path.Invoices.PaymentReferenceNumbers { .init(contract: contract) }
}

extension Chargebee.Path.Invoices.PaymentReferenceNumbers {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        id: ChargebeeContracts3.Invoices.PaymentReferenceNumbers.Request.ListQuery.Id? = nil,
        paymentReferenceNumber: ChargebeeContracts3.Invoices.PaymentReferenceNumbers.Request.ListQuery.PaymentReferenceNumber? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.PaymentReferenceNumbers.Reply.List {
        try await self.contract.invoices.paymentReferenceNumbers.list(
            ChargebeeContracts3.Invoices.PaymentReferenceNumbers.Request.ListQuery(limit: limit, offset: offset, id: id, paymentReferenceNumber: paymentReferenceNumber),
            ChargebeeContracts3.Invoices.PaymentReferenceNumbers.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
