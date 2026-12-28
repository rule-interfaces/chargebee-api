public import Chargebee_Contracts_3
public import Chargebee_Types
public import Coder
public import Email
public import IETF_RFC_3986

extension Chargebee.Path {
    public struct Invoice: Sendable {
        package let contract: ChargebeeContracts.API
        package let invoiceId: String
    }
}

extension Chargebee.Path {
    public func invoice(_ invoiceId: String) -> Chargebee.Path.Invoice { .init(contract: contract, invoiceId: invoiceId) }
}

extension Chargebee.Path.Invoice {
    public func deleteLineItems(
        _ headers: ChargebeeContracts3.Invoices.Request.DeleteLineItemsHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.DeleteLineItems
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.DeleteLineItems {
        try await self.contract.invoices.deleteLineItems(invoiceId: self.invoiceId, headers, request)
    }

    public func removeCreditNote(
        _ headers: ChargebeeContracts3.Invoices.Request.RemoveCreditNoteHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.RemoveCreditNote
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.RemoveCreditNote {
        try await self.contract.invoices.removeCreditNote(invoiceId: self.invoiceId, headers, request)
    }

    public func removePayment(
        _ headers: ChargebeeContracts3.Invoices.Request.RemovePaymentHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.RemovePayment
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.RemovePayment {
        try await self.contract.invoices.removePayment(invoiceId: self.invoiceId, headers, request)
    }

    public func stopDunning(
        _ headers: ChargebeeContracts3.Invoices.Request.StopDunningHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.StopDunning
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.StopDunning {
        try await self.contract.invoices.stopDunning(invoiceId: self.invoiceId, headers, request)
    }

    public func applyPayments(
        _ headers: ChargebeeContracts3.Invoices.Request.ApplyPaymentsHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.ApplyPayments
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.ApplyPayments {
        try await self.contract.invoices.applyPayments(invoiceId: self.invoiceId, headers, request)
    }

    public func applyPaymentScheduleScheme(
        _ headers: ChargebeeContracts3.Invoices.Request.ApplyPaymentScheduleSchemeHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.ApplyPaymentScheduleScheme
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.ApplyPaymentScheduleScheme {
        try await self.contract.invoices.applyPaymentScheduleScheme(invoiceId: self.invoiceId, headers, request)
    }

    public func void(
        _ headers: ChargebeeContracts3.Invoices.Request.VoidHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.Void
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.Void {
        try await self.contract.invoices.void(invoiceId: self.invoiceId, headers, request)
    }

    public func addCharge(
        _ headers: ChargebeeContracts3.Invoices.Request.AddChargeHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.AddCharge
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.AddCharge {
        try await self.contract.invoices.addCharge(invoiceId: self.invoiceId, headers, request)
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
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.SendEinvoice {
        try await self.contract.invoices.sendEinvoice(
            invoiceId: self.invoiceId,
            ChargebeeContracts3.Invoices.Request.SendEinvoiceHeaders(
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

    public func writeOff(
        _ headers: ChargebeeContracts3.Invoices.Request.WriteOffHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.WriteOff
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.WriteOff {
        try await self.contract.invoices.writeOff(invoiceId: self.invoiceId, headers, request)
    }

    public func addChargeItem(
        _ headers: ChargebeeContracts3.Invoices.Request.AddChargeItemHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.AddChargeItem
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.AddChargeItem {
        try await self.contract.invoices.addChargeItem(invoiceId: self.invoiceId, headers, request)
    }

    public func pauseDunning(
        _ headers: ChargebeeContracts3.Invoices.Request.PauseDunningHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.PauseDunning
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.PauseDunning {
        try await self.contract.invoices.pauseDunning(invoiceId: self.invoiceId, headers, request)
    }

    public func voidBeforeCapture(
        _ headers: ChargebeeContracts3.Invoices.Request.VoidBeforeCaptureHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.VoidBeforeCapture
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.VoidBeforeCapture {
        try await self.contract.invoices.voidBeforeCapture(invoiceId: self.invoiceId, headers, request)
    }

    public func close(
        _ headers: ChargebeeContracts3.Invoices.Request.CloseHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.Close
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.Close {
        try await self.contract.invoices.close(invoiceId: self.invoiceId, headers, request)
    }

    public func applyCredits(
        _ headers: ChargebeeContracts3.Invoices.Request.ApplyCreditsHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.ApplyCredits
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.ApplyCredits {
        try await self.contract.invoices.applyCredits(invoiceId: self.invoiceId, headers, request)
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
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.SendEmail {
        try await self.contract.invoices.sendEmail(
            invoiceId: self.invoiceId,
            ChargebeeContracts3.Invoices.Request.SendEmailHeaders(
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

    public func get(
        _ query: ChargebeeContracts3.Invoices.Request.GetQuery,
        _ headers: ChargebeeContracts3.Invoices.Request.GetHeaders
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.Get {
        try await self.contract.invoices.get(invoiceId: self.invoiceId, query, headers)
    }

    public func updateDetails(
        _ headers: ChargebeeContracts3.Invoices.Request.UpdateDetailsHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.UpdateDetails
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.UpdateDetails {
        try await self.contract.invoices.updateDetails(invoiceId: self.invoiceId, headers, request)
    }

    public func recordPayment(
        _ headers: ChargebeeContracts3.Invoices.Request.RecordPaymentHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.RecordPayment
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.RecordPayment {
        try await self.contract.invoices.recordPayment(invoiceId: self.invoiceId, headers, request)
    }

    public func delete(
        _ headers: ChargebeeContracts3.Invoices.Request.DeleteHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.Delete
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.Delete {
        try await self.contract.invoices.delete(invoiceId: self.invoiceId, headers, request)
    }

    public func resumeDunning(
        _ headers: ChargebeeContracts3.Invoices.Request.ResumeDunningHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.ResumeDunning
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.ResumeDunning {
        try await self.contract.invoices.resumeDunning(invoiceId: self.invoiceId, headers, request)
    }

    public func recordTaxWithheld(
        _ headers: ChargebeeContracts3.Invoices.Request.RecordTaxWithheldHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.RecordTaxWithheld
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.RecordTaxWithheld {
        try await self.contract.invoices.recordTaxWithheld(invoiceId: self.invoiceId, headers, request)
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
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.ResendEinvoice {
        try await self.contract.invoices.resendEinvoice(
            invoiceId: self.invoiceId,
            ChargebeeContracts3.Invoices.Request.ResendEinvoiceHeaders(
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

    public func removeTaxWithheld(
        _ headers: ChargebeeContracts3.Invoices.Request.RemoveTaxWithheldHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.RemoveTaxWithheld
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.RemoveTaxWithheld {
        try await self.contract.invoices.removeTaxWithheld(invoiceId: self.invoiceId, headers, request)
    }

    public func removePaymentScheduleScheme(
        _ headers: ChargebeeContracts3.Invoices.Request.RemovePaymentScheduleSchemeHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.RemovePaymentScheduleScheme
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.RemovePaymentScheduleScheme {
        try await self.contract.invoices.removePaymentScheduleScheme(invoiceId: self.invoiceId, headers, request)
    }

    public func collectPayment(
        _ headers: ChargebeeContracts3.Invoices.Request.CollectPaymentHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.CollectPayment
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.CollectPayment {
        try await self.contract.invoices.collectPayment(invoiceId: self.invoiceId, headers, request)
    }

    public func syncUsages(
        chargebeeRequestOriginDevice: String? = nil,
        chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
        chargebeeRequestOriginIp: String? = nil,
        chargebeeEventActions: String? = nil,
        chargebeeEventEmail: String? = nil,
        chargebeeEventWebhook: String? = nil,
        chargebeeBusinessEntityId: String? = nil
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.SyncUsages {
        try await self.contract.invoices.syncUsages(
            invoiceId: self.invoiceId,
            ChargebeeContracts3.Invoices.Request.SyncUsagesHeaders(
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

    public func refund(
        _ headers: ChargebeeContracts3.Invoices.Request.RefundHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.Refund
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.Refund {
        try await self.contract.invoices.refund(invoiceId: self.invoiceId, headers, request)
    }

    public func recordRefund(
        _ headers: ChargebeeContracts3.Invoices.Request.RecordRefundHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.RecordRefund
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.RecordRefund {
        try await self.contract.invoices.recordRefund(invoiceId: self.invoiceId, headers, request)
    }

    public func pdf(
        _ headers: ChargebeeContracts3.Invoices.Request.PdfHeaders,
        _ request: ChargebeeContracts3.Invoices.Request.Pdf
    ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.Pdf {
        try await self.contract.invoices.pdf(invoiceId: self.invoiceId, headers, request)
    }
}
