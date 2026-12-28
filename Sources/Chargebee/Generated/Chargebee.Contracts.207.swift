public import Chargebee_Contracts_3
public import Chargebee_Types
public import Coder
public import Email
public import IETF_RFC_3986

extension Chargebee.Path {
    public struct CreditNote: Sendable {
        package let contract: ChargebeeContracts.API
        package let creditNoteId: String
    }
}

extension Chargebee.Path {
    public func creditNote(_ creditNoteId: String) -> Chargebee.Path.CreditNote { .init(contract: contract, creditNoteId: creditNoteId) }
}

extension Chargebee.Path.CreditNote {
    public func recordRefund(
        _ headers: ChargebeeContracts3.CreditNotes.Request.RecordRefundHeaders,
        _ request: ChargebeeContracts3.CreditNotes.Request.RecordRefund
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.RecordRefund {
        try await self.contract.creditNotes.recordRefund(creditNoteId: self.creditNoteId, headers, request)
    }

    public func delete(
        _ headers: ChargebeeContracts3.CreditNotes.Request.DeleteHeaders,
        _ request: ChargebeeContracts3.CreditNotes.Request.Delete
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.Delete {
        try await self.contract.creditNotes.delete(creditNoteId: self.creditNoteId, headers, request)
    }

    public func pdf(
        _ headers: ChargebeeContracts3.CreditNotes.Request.PdfHeaders,
        _ request: ChargebeeContracts3.CreditNotes.Request.Pdf
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.Pdf {
        try await self.contract.creditNotes.pdf(creditNoteId: self.creditNoteId, headers, request)
    }

    public func sendEinvoice(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.SendEinvoice {
        try await self.contract.creditNotes.sendEinvoice(
            creditNoteId: self.creditNoteId,
            ChargebeeContracts3.CreditNotes.Request.SendEinvoiceHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func void(
        _ headers: ChargebeeContracts3.CreditNotes.Request.VoidHeaders,
        _ request: ChargebeeContracts3.CreditNotes.Request.Void
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.Void {
        try await self.contract.creditNotes.void(creditNoteId: self.creditNoteId, headers, request)
    }

    public func refund(
        _ headers: ChargebeeContracts3.CreditNotes.Request.RefundHeaders,
        _ request: ChargebeeContracts3.CreditNotes.Request.Refund
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.Refund {
        try await self.contract.creditNotes.refund(creditNoteId: self.creditNoteId, headers, request)
    }

    public func update(
        _ headers: ChargebeeContracts3.CreditNotes.Request.UpdateHeaders,
        _ request: ChargebeeContracts3.CreditNotes.Request.Update
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.Update {
        try await self.contract.creditNotes.update(creditNoteId: self.creditNoteId, headers, request)
    }

    public func resendEinvoice(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.ResendEinvoice {
        try await self.contract.creditNotes.resendEinvoice(
            creditNoteId: self.creditNoteId,
            ChargebeeContracts3.CreditNotes.Request.ResendEinvoiceHeaders(
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }

    public func removeTaxWithheldRefund(
        _ headers: ChargebeeContracts3.CreditNotes.Request.RemoveTaxWithheldRefundHeaders,
        _ request: ChargebeeContracts3.CreditNotes.Request.RemoveTaxWithheldRefund
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.RemoveTaxWithheldRefund {
        try await self.contract.creditNotes.removeTaxWithheldRefund(creditNoteId: self.creditNoteId, headers, request)
    }

    public func get(
        _ query: ChargebeeContracts3.CreditNotes.Request.GetQuery,
        _ headers: ChargebeeContracts3.CreditNotes.Request.GetHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.Get {
        try await self.contract.creditNotes.get(creditNoteId: self.creditNoteId, query, headers)
    }

    public func sendEmail(
        prefer: String,
        chargebeeRequestId: String,
        chargebeeAsyncCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.SendEmail {
        try await self.contract.creditNotes.sendEmail(
            creditNoteId: self.creditNoteId,
            ChargebeeContracts3.CreditNotes.Request.SendEmailHeaders(
                prefer: prefer,
                chargebeeRequestId: chargebeeRequestId,
                chargebeeAsyncCallbackUrl: chargebeeAsyncCallbackUrl,
                chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
                chargebeeRequestOriginUser: chargebeeRequestOriginUser,
                chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
                chargebeeRequestOriginIp: chargebeeRequestOriginIp,
                chargebeeEventActions: chargebeeEventActions,
                chargebeeEventEmail: chargebeeEventEmail,
                chargebeeEventWebhook: chargebeeEventWebhook,
                chargebeeBusinessEntityId: chargebeeBusinessEntityId
            )
        )
    }
}
