public import Chargebee_Calls_1
public import Chargebee_Contracts_3
public import Coder
public import Email

extension Chargebee.Path.CreditNote {
    public struct DownloadEinvoice: Sendable {
        package let contract: ChargebeeContracts.API
        package let creditNoteId: String
    }
}

extension Chargebee.Path.CreditNote {
    public var downloadEinvoice: Chargebee.Path.CreditNote.DownloadEinvoice { .init(contract: contract, creditNoteId: creditNoteId) }
}

extension Chargebee.Path.CreditNote.DownloadEinvoice {
    public func get(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.DownloadEinvoice.Reply.Get {
        try await self.contract.creditNotes.downloadEinvoice.get(
            creditNoteId: self.creditNoteId,
            ChargebeeContracts3.CreditNotes.DownloadEinvoice.Request.GetHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
