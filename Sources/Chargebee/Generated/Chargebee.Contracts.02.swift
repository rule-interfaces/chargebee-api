public import Chargebee_Calls_1
public import Chargebee_Calls_2
public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path.Invoice {
    public struct DownloadEinvoice: Sendable {
        package let contract: ChargebeeContracts.API
        package let invoiceId: String
    }
}

extension Chargebee.Path.Invoice {
    public var downloadEinvoice: Chargebee.Path.Invoice.DownloadEinvoice { .init(contract: contract, invoiceId: invoiceId) }
}

extension Chargebee.Path.Invoice.DownloadEinvoice {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.DownloadEinvoice.Reply.Get {
        try await self.contract.invoices.downloadEinvoice.get(
            invoiceId: self.invoiceId,
            ChargebeeContracts3.Invoices.DownloadEinvoice.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
