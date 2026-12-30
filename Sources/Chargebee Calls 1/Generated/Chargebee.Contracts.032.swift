public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path {
    public struct PaymentSchedules: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var paymentSchedules: Chargebee.Path.PaymentSchedules { .init(contract: contract) }
}

extension Chargebee.Path.PaymentSchedules {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        invoiceId: ChargebeeContracts3.PaymentSchedules.Request.ListQuery.InvoiceId? = nil,
        id: ChargebeeContracts3.PaymentSchedules.Request.ListQuery.Id? = nil,
        updatedAt: ChargebeeContracts3.PaymentSchedules.Request.ListQuery.UpdatedAt? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.PaymentSchedules.Reply.List {
        try await self.contract.paymentSchedules.list(
            ChargebeeContracts3.PaymentSchedules.Request.ListQuery(limit: limit, offset: offset, invoiceId: invoiceId, id: id, updatedAt: updatedAt),
            ChargebeeContracts3.PaymentSchedules.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
