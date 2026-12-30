public import Chargebee_Calls_1
public import Chargebee_Contracts_7
public import Coder
public import Email

extension Chargebee.Path {
    public struct InvoiceRetryContexts: Sendable {
        package let contract: ChargebeeContracts.API
    }
}

extension Chargebee.Path {
    public var invoiceRetryContexts: Chargebee.Path.InvoiceRetryContexts { .init(contract: contract) }
}

extension Chargebee.Path.InvoiceRetryContexts {
    public func list(
        limit: Int32? = nil,
        offset: String? = nil,
        invoiceId: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.InvoiceId? = nil,
        retrySegmentId: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.RetrySegmentId? = nil,
        invoice: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice? = nil,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts7.InvoiceRetryContexts.Reply.List {
        try await self.contract.invoiceRetryContexts.list(
            ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery(limit: limit, offset: offset, invoiceId: invoiceId, retrySegmentId: retrySegmentId, invoice: invoice),
            ChargebeeContracts7.InvoiceRetryContexts.Request.ListHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
