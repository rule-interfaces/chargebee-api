public import Chargebee_Types
public import Chargebee_Types_1
public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension ChargebeeContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoices: Invoices.Interface, Sendable {
        public protocol Interface {
            var paymentSchedules: ChargebeeContracts3.Invoices.PaymentSchedules { get }
            var createForChargeItemsAndCharges: ChargebeeContracts3.Invoices.CreateForChargeItemsAndCharges { get }
            var importInvoice: ChargebeeContracts3.Invoices.ImportInvoice { get }
            var paymentReferenceNumbers: ChargebeeContracts3.Invoices.PaymentReferenceNumbers { get }
            var downloadEinvoice: ChargebeeContracts3.Invoices.DownloadEinvoice { get }
            var payments: ChargebeeContracts3.Invoices.Payments { get }
            var paymentVouchers: ChargebeeContracts3.Invoices.PaymentVouchers { get }
            func deleteLineItems(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.DeleteLineItemsHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.DeleteLineItems
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.DeleteLineItems
            func removeCreditNote(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.RemoveCreditNoteHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.RemoveCreditNote
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.RemoveCreditNote
            func removePayment(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.RemovePaymentHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.RemovePayment
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.RemovePayment
            func stopDunning(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.StopDunningHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.StopDunning
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.StopDunning
            func applyPayments(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.ApplyPaymentsHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.ApplyPayments
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.ApplyPayments
            func applyPaymentScheduleScheme(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.ApplyPaymentScheduleSchemeHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.ApplyPaymentScheduleScheme
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.ApplyPaymentScheduleScheme
            func void(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.VoidHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.Void
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.Void
            func addCharge(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.AddChargeHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.AddCharge
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.AddCharge
            func sendEinvoice(invoiceId: String, _ headers: ChargebeeContracts3.Invoices.Request.SendEinvoiceHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.SendEinvoice
            func writeOff(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.WriteOffHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.WriteOff
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.WriteOff
            func addChargeItem(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.AddChargeItemHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.AddChargeItem
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.AddChargeItem
            func pauseDunning(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.PauseDunningHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.PauseDunning
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.PauseDunning
            func list(
                _ query: ChargebeeContracts3.Invoices.Request.ListQuery,
                _ headers: ChargebeeContracts3.Invoices.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.List
            func voidBeforeCapture(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.VoidBeforeCaptureHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.VoidBeforeCapture
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.VoidBeforeCapture
            func close(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.CloseHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.Close
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.Close
            func applyCredits(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.ApplyCreditsHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.ApplyCredits
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.ApplyCredits
            func sendEmail(invoiceId: String, _ headers: ChargebeeContracts3.Invoices.Request.SendEmailHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.SendEmail
            func get(
                invoiceId: String,
                _ query: ChargebeeContracts3.Invoices.Request.GetQuery,
                _ headers: ChargebeeContracts3.Invoices.Request.GetHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.Get
            func updateDetails(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.UpdateDetailsHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.UpdateDetails
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.UpdateDetails
            func recordPayment(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.RecordPaymentHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.RecordPayment
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.RecordPayment
            func delete(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.DeleteHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.Delete
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.Delete
            func resumeDunning(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.ResumeDunningHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.ResumeDunning
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.ResumeDunning
            func recordTaxWithheld(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.RecordTaxWithheldHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.RecordTaxWithheld
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.RecordTaxWithheld
            func resendEinvoice(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.ResendEinvoiceHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.ResendEinvoice
            func removeTaxWithheld(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.RemoveTaxWithheldHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.RemoveTaxWithheld
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.RemoveTaxWithheld
            func removePaymentScheduleScheme(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.RemovePaymentScheduleSchemeHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.RemovePaymentScheduleScheme
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.RemovePaymentScheduleScheme
            func collectPayment(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.CollectPaymentHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.CollectPayment
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.CollectPayment
            func syncUsages(invoiceId: String, _ headers: ChargebeeContracts3.Invoices.Request.SyncUsagesHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.SyncUsages
            func refund(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.RefundHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.Refund
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.Refund
            func recordRefund(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.RecordRefundHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.RecordRefund
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.RecordRefund
            func pdf(
                invoiceId: String,
                _ headers: ChargebeeContracts3.Invoices.Request.PdfHeaders,
                _ request: ChargebeeContracts3.Invoices.Request.Pdf
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.Invoices.Reply.Pdf
        }
    }
}

extension ChargebeeContracts3.Invoices: HTTP.Interface {}

extension ChargebeeContracts3.Invoices.DeleteLineItems: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "delete_line_items"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.DeleteLineItemsHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.DeleteLineItems.self)
    }
}

extension ChargebeeContracts3.Invoices.RemoveCreditNote: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "remove_credit_note"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.RemoveCreditNoteHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.RemoveCreditNote.self)
    }
}

extension ChargebeeContracts3.Invoices.RemovePayment: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "remove_payment"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.RemovePaymentHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.RemovePayment.self)
    }
}

extension ChargebeeContracts3.Invoices.StopDunning: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "stop_dunning"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.StopDunningHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.StopDunning.self)
    }
}

extension ChargebeeContracts3.Invoices.ApplyPayments: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "apply_payments"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.ApplyPaymentsHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.ApplyPayments.self)
    }
}

extension ChargebeeContracts3.Invoices.ApplyPaymentScheduleScheme: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "apply_payment_schedule_scheme"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.ApplyPaymentScheduleSchemeHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.ApplyPaymentScheduleScheme.self)
    }
}

extension ChargebeeContracts3.Invoices.Void: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "void"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.VoidHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.Void.self)
    }
}

extension ChargebeeContracts3.Invoices.AddCharge: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "add_charge"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.AddChargeHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.AddCharge.self)
    }
}

extension ChargebeeContracts3.Invoices.SendEinvoice: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "send_einvoice"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.SendEinvoiceHeaders.self)
    }
}

extension ChargebeeContracts3.Invoices.WriteOff: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "write_off"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.WriteOffHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.WriteOff.self)
    }
}

extension ChargebeeContracts3.Invoices.AddChargeItem: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "add_charge_item"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.AddChargeItemHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.AddChargeItem.self)
    }
}

extension ChargebeeContracts3.Invoices.PauseDunning: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "pause_dunning"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.PauseDunningHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.PauseDunning.self)
    }
}

extension ChargebeeContracts3.Invoices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/invoices"
        HTTP.Query.form(ChargebeeContracts3.Invoices.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts3.Invoices.VoidBeforeCapture: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "void_before_capture"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.VoidBeforeCaptureHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.VoidBeforeCapture.self)
    }
}

extension ChargebeeContracts3.Invoices.Close: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "close"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.CloseHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.Close.self)
    }
}

extension ChargebeeContracts3.Invoices.ApplyCredits: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "apply_credits"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.ApplyCreditsHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.ApplyCredits.self)
    }
}

extension ChargebeeContracts3.Invoices.SendEmail: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "send_email"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.SendEmailHeaders.self)
    }
}

extension ChargebeeContracts3.Invoices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/invoices/payment_reference_numbers")
        "api/v2/invoices"
        \.invoiceId
        HTTP.Query.form(ChargebeeContracts3.Invoices.Request.GetQuery.self)
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts3.Invoices.UpdateDetails: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "update_details"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.UpdateDetailsHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.UpdateDetails.self)
    }
}

extension ChargebeeContracts3.Invoices.RecordPayment: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "record_payment"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.RecordPaymentHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.RecordPayment.self)
    }
}

extension ChargebeeContracts3.Invoices.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "delete"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.DeleteHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.Delete.self)
    }
}

extension ChargebeeContracts3.Invoices.ResumeDunning: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "resume_dunning"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.ResumeDunningHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.ResumeDunning.self)
    }
}

extension ChargebeeContracts3.Invoices.RecordTaxWithheld: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "record_tax_withheld"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.RecordTaxWithheldHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.RecordTaxWithheld.self)
    }
}

extension ChargebeeContracts3.Invoices.ResendEinvoice: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "resend_einvoice"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.ResendEinvoiceHeaders.self)
    }
}

extension ChargebeeContracts3.Invoices.RemoveTaxWithheld: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "remove_tax_withheld"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.RemoveTaxWithheldHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.RemoveTaxWithheld.self)
    }
}

extension ChargebeeContracts3.Invoices.RemovePaymentScheduleScheme: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "remove_payment_schedule_scheme"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.RemovePaymentScheduleSchemeHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.RemovePaymentScheduleScheme.self)
    }
}

extension ChargebeeContracts3.Invoices.CollectPayment: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "collect_payment"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.CollectPaymentHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.CollectPayment.self)
    }
}

extension ChargebeeContracts3.Invoices.SyncUsages: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "sync_usages"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.SyncUsagesHeaders.self)
    }
}

extension ChargebeeContracts3.Invoices.Refund: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "refund"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.RefundHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.Refund.self)
    }
}

extension ChargebeeContracts3.Invoices.RecordRefund: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "record_refund"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.RecordRefundHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.RecordRefund.self)
    }
}

extension ChargebeeContracts3.Invoices.Pdf: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/invoices"
        \.invoiceId
        "pdf"
        HTTP.Header.record(ChargebeeContracts3.Invoices.Request.PdfHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.Invoices.Request.Pdf.self)
    }
}

extension ChargebeeContracts3.Invoices {
    public enum Request {}
}

extension ChargebeeContracts3.Invoices.Request {
    public struct DeleteLineItemsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake)
    public struct DeleteLineItems: Hashable, Sendable, Form.Coded {
        public var lineItems: ChargebeeContracts3.Invoices.Request.DeleteLineItems.LineItems?

        public init(lineItems: ChargebeeContracts3.Invoices.Request.DeleteLineItems.LineItems? = nil) {
            self.lineItems = lineItems
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct RemoveCreditNoteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake)
    public struct RemoveCreditNote: Hashable, Sendable, Form.Coded {
        public var creditNote: ChargebeeContracts3.Invoices.Request.RemoveCreditNote.CreditNote?

        public init(creditNote: ChargebeeContracts3.Invoices.Request.RemoveCreditNote.CreditNote? = nil) {
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct RemovePaymentHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake)
    public struct RemovePayment: Hashable, Sendable, Form.Coded {
        public var transaction: ChargebeeContracts3.Invoices.Request.RemovePayment.Transaction?

        public init(transaction: ChargebeeContracts3.Invoices.Request.RemovePayment.Transaction? = nil) {
            self.transaction = transaction
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct StopDunningHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StopDunning: Hashable, Sendable, Form.Coded {
        public var comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct ApplyPaymentsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake)
    public struct ApplyPayments: Hashable, Sendable, Form.Coded {
        public var comment: String?
        public var transactions: ChargebeeContracts3.Invoices.Request.ApplyPayments.Transactions?

        public init(comment: String? = nil, transactions: ChargebeeContracts3.Invoices.Request.ApplyPayments.Transactions? = nil) {
            self.comment = comment
            self.transactions = transactions
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct ApplyPaymentScheduleSchemeHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ApplyPaymentScheduleScheme: Hashable, Sendable, Form.Coded {
        public var schemeId: String
        public var amount: Int64?

        public init(schemeId: String, amount: Int64? = nil) {
            self.schemeId = schemeId
            self.amount = amount
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct VoidHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Void: Hashable, Sendable, Form.Coded {
        public var comment: String?
        public var voidReasonCode: String?

        public init(comment: String? = nil, voidReasonCode: String? = nil) {
            self.comment = comment
            self.voidReasonCode = voidReasonCode
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct AddChargeHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake)
    public struct AddCharge: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var description: String
        public var avalaraSaleType: ChargebeeContracts3.Invoices.Request.AddCharge.AvalaraSaleType?
        public var avalaraTransactionType: Int32?
        public var avalaraServiceType: Int32?
        public var avalaraTaxCode: String?
        public var hsnCode: String?
        public var taxjarProductCode: String?
        public var comment: String?
        public var subscriptionId: String?
        public var lineItem: ChargebeeContracts3.Invoices.Request.AddCharge.LineItem?

        public init(
            amount: Int64,
            description: String,
            avalaraSaleType: ChargebeeContracts3.Invoices.Request.AddCharge.AvalaraSaleType? = nil,
            avalaraTransactionType: Int32? = nil,
            avalaraServiceType: Int32? = nil,
            avalaraTaxCode: String? = nil,
            hsnCode: String? = nil,
            taxjarProductCode: String? = nil,
            comment: String? = nil,
            subscriptionId: String? = nil,
            lineItem: ChargebeeContracts3.Invoices.Request.AddCharge.LineItem? = nil
        ) {
            self.amount = amount
            self.description = description
            self.avalaraSaleType = avalaraSaleType
            self.avalaraTransactionType = avalaraTransactionType
            self.avalaraServiceType = avalaraServiceType
            self.avalaraTaxCode = avalaraTaxCode
            self.hsnCode = hsnCode
            self.taxjarProductCode = taxjarProductCode
            self.comment = comment
            self.subscriptionId = subscriptionId
            self.lineItem = lineItem
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct SendEinvoiceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct WriteOffHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct WriteOff: Hashable, Sendable, Form.Coded {
        public var comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct AddChargeItemHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake)
    public struct AddChargeItem: Hashable, Sendable, Form.Coded {
        public var comment: String?
        public var subscriptionId: String?
        public var itemPrice: ChargebeeContracts3.Invoices.Request.AddChargeItem.ItemPrice?
        public var itemTiers: ChargebeeContracts3.Invoices.Request.AddChargeItem.ItemTiers?

        public init(
            comment: String? = nil,
            subscriptionId: String? = nil,
            itemPrice: ChargebeeContracts3.Invoices.Request.AddChargeItem.ItemPrice? = nil,
            itemTiers: ChargebeeContracts3.Invoices.Request.AddChargeItem.ItemTiers? = nil
        ) {
            self.comment = comment
            self.subscriptionId = subscriptionId
            self.itemPrice = itemPrice
            self.itemTiers = itemTiers
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct PauseDunningHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PauseDunning: Hashable, Sendable, Form.Coded {
        public var expectedPaymentDate: Int64
        public var comment: String?

        public init(expectedPaymentDate: Int64, comment: String? = nil) {
            self.expectedPaymentDate = expectedPaymentDate
            self.comment = comment
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var includeDeleted: Bool?
        public var id: ChargebeeContracts3.Invoices.Request.ListQuery.Id?
        public var subscriptionId: ChargebeeContracts3.Invoices.Request.ListQuery.SubscriptionId?
        public var customerId: ChargebeeContracts3.Invoices.Request.ListQuery.CustomerId?
        public var recurring: ChargebeeContracts3.Invoices.Request.ListQuery.Recurring?
        public var status: ChargebeeContracts3.Invoices.Request.ListQuery.Status?
        public var priceType: ChargebeeContracts3.Invoices.Request.ListQuery.PriceType?
        public var date: ChargebeeContracts3.Invoices.Request.ListQuery.Date?
        public var paidAt: ChargebeeContracts3.Invoices.Request.ListQuery.PaidAt?
        public var total: ChargebeeContracts3.Invoices.Request.ListQuery.Total?
        public var amountPaid: ChargebeeContracts3.Invoices.Request.ListQuery.AmountPaid?
        public var amountAdjusted: ChargebeeContracts3.Invoices.Request.ListQuery.AmountAdjusted?
        public var creditsApplied: ChargebeeContracts3.Invoices.Request.ListQuery.CreditsApplied?
        public var amountDue: ChargebeeContracts3.Invoices.Request.ListQuery.AmountDue?
        public var dunningStatus: ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus?
        public var paymentOwner: ChargebeeContracts3.Invoices.Request.ListQuery.PaymentOwner?
        public var updatedAt: ChargebeeContracts3.Invoices.Request.ListQuery.UpdatedAt?
        public var channel: ChargebeeContracts3.Invoices.Request.ListQuery.Channel?
        public var voidedAt: ChargebeeContracts3.Invoices.Request.ListQuery.VoidedAt?
        public var voidReasonCode: ChargebeeContracts3.Invoices.Request.ListQuery.VoidReasonCode?
        public var sortBy: ChargebeeContracts3.Invoices.Request.ListQuery.SortBy?
        public var exclude: ChargebeeContracts3.Invoices.Request.ListQuery.Exclude?
        public var einvoice: ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice?

        @inline(never)
        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            includeDeleted: Bool? = nil,
            id: ChargebeeContracts3.Invoices.Request.ListQuery.Id? = nil,
            subscriptionId: ChargebeeContracts3.Invoices.Request.ListQuery.SubscriptionId? = nil,
            customerId: ChargebeeContracts3.Invoices.Request.ListQuery.CustomerId? = nil,
            recurring: ChargebeeContracts3.Invoices.Request.ListQuery.Recurring? = nil,
            status: ChargebeeContracts3.Invoices.Request.ListQuery.Status? = nil,
            priceType: ChargebeeContracts3.Invoices.Request.ListQuery.PriceType? = nil,
            date: ChargebeeContracts3.Invoices.Request.ListQuery.Date? = nil,
            paidAt: ChargebeeContracts3.Invoices.Request.ListQuery.PaidAt? = nil,
            total: ChargebeeContracts3.Invoices.Request.ListQuery.Total? = nil,
            amountPaid: ChargebeeContracts3.Invoices.Request.ListQuery.AmountPaid? = nil,
            amountAdjusted: ChargebeeContracts3.Invoices.Request.ListQuery.AmountAdjusted? = nil,
            creditsApplied: ChargebeeContracts3.Invoices.Request.ListQuery.CreditsApplied? = nil,
            amountDue: ChargebeeContracts3.Invoices.Request.ListQuery.AmountDue? = nil,
            dunningStatus: ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus? = nil,
            paymentOwner: ChargebeeContracts3.Invoices.Request.ListQuery.PaymentOwner? = nil,
            updatedAt: ChargebeeContracts3.Invoices.Request.ListQuery.UpdatedAt? = nil,
            channel: ChargebeeContracts3.Invoices.Request.ListQuery.Channel? = nil,
            voidedAt: ChargebeeContracts3.Invoices.Request.ListQuery.VoidedAt? = nil,
            voidReasonCode: ChargebeeContracts3.Invoices.Request.ListQuery.VoidReasonCode? = nil,
            sortBy: ChargebeeContracts3.Invoices.Request.ListQuery.SortBy? = nil,
            exclude: ChargebeeContracts3.Invoices.Request.ListQuery.Exclude? = nil,
            einvoice: ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.includeDeleted = includeDeleted
            self.id = id
            self.subscriptionId = subscriptionId
            self.customerId = customerId
            self.recurring = recurring
            self.status = status
            self.priceType = priceType
            self.date = date
            self.paidAt = paidAt
            self.total = total
            self.amountPaid = amountPaid
            self.amountAdjusted = amountAdjusted
            self.creditsApplied = creditsApplied
            self.amountDue = amountDue
            self.dunningStatus = dunningStatus
            self.paymentOwner = paymentOwner
            self.updatedAt = updatedAt
            self.channel = channel
            self.voidedAt = voidedAt
            self.voidReasonCode = voidReasonCode
            self.sortBy = sortBy
            self.exclude = exclude
            self.einvoice = einvoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct VoidBeforeCaptureHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct VoidBeforeCapture: Hashable, Sendable, Form.Coded {
        public var comment: String?
        public var voidReasonCode: String?
        public var invoiceAction: ChargebeeContracts3.Invoices.Request.VoidBeforeCapture.InvoiceAction?

        public init(comment: String? = nil, voidReasonCode: String? = nil, invoiceAction: ChargebeeContracts3.Invoices.Request.VoidBeforeCapture.InvoiceAction? = nil) {
            self.comment = comment
            self.voidReasonCode = voidReasonCode
            self.invoiceAction = invoiceAction
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct CloseHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake)
    public struct Close: Hashable, Sendable, Form.Coded {
        public var comment: String?
        public var invoiceNote: String?
        public var removeGeneralNote: Bool?
        public var invoiceDate: Int64?
        public var notesToRemove: ChargebeeContracts3.Invoices.Request.Close.NotesToRemove?
        @Remaining
        public var additional: [String: String]

        public init(
            comment: String? = nil,
            invoiceNote: String? = nil,
            removeGeneralNote: Bool? = nil,
            invoiceDate: Int64? = nil,
            notesToRemove: ChargebeeContracts3.Invoices.Request.Close.NotesToRemove? = nil,
            additional: [String: String] = [:]
        ) {
            self.comment = comment
            self.invoiceNote = invoiceNote
            self.removeGeneralNote = removeGeneralNote
            self.invoiceDate = invoiceDate
            self.notesToRemove = notesToRemove
            self.additional = additional
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct ApplyCreditsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake)
    public struct ApplyCredits: Hashable, Sendable, Form.Coded {
        public var comment: String?
        public var creditNotes: ChargebeeContracts3.Invoices.Request.ApplyCredits.CreditNotes?

        public init(comment: String? = nil, creditNotes: ChargebeeContracts3.Invoices.Request.ApplyCredits.CreditNotes? = nil) {
            self.comment = comment
            self.creditNotes = creditNotes
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct SendEmailHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var prefer: String
        public var chargebeeRequestId: String
        public var chargebeeAsyncCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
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
        ) {
            self.prefer = prefer
            self.chargebeeRequestId = chargebeeRequestId
            self.chargebeeAsyncCallbackUrl = chargebeeAsyncCallbackUrl
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var lineItemsLimit: Int32?
        public var lineItemsOffset: String?

        public init(lineItemsLimit: Int32? = nil, lineItemsOffset: String? = nil) {
            self.lineItemsLimit = lineItemsLimit
            self.lineItemsOffset = lineItemsOffset
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct UpdateDetailsHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake)
    public struct UpdateDetails: Hashable, Sendable, Form.Coded {
        public var vatNumber: String?
        public var vatNumberPrefix: String?
        public var poNumber: String?
        public var comment: String?
        public var billingAddress: ChargebeeContracts3.Invoices.Request.UpdateDetails.BillingAddress?
        public var shippingAddress: ChargebeeContracts3.Invoices.Request.UpdateDetails.ShippingAddress?
        public var statementDescriptor: ChargebeeContracts3.Invoices.Request.UpdateDetails.StatementDescriptor?
        @Remaining
        public var additional: [String: String]

        @inline(never)
        public init(
            vatNumber: String? = nil,
            vatNumberPrefix: String? = nil,
            poNumber: String? = nil,
            comment: String? = nil,
            billingAddress: ChargebeeContracts3.Invoices.Request.UpdateDetails.BillingAddress? = nil,
            shippingAddress: ChargebeeContracts3.Invoices.Request.UpdateDetails.ShippingAddress? = nil,
            statementDescriptor: ChargebeeContracts3.Invoices.Request.UpdateDetails.StatementDescriptor? = nil,
            additional: [String: String] = [:]
        ) {
            self.vatNumber = vatNumber
            self.vatNumberPrefix = vatNumberPrefix
            self.poNumber = poNumber
            self.comment = comment
            self.billingAddress = billingAddress
            self.shippingAddress = shippingAddress
            self.statementDescriptor = statementDescriptor
            self.additional = additional
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct RecordPaymentHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake)
    public struct RecordPayment: Hashable, Sendable, Form.Coded {
        public var comment: String?
        public var transaction: ChargebeeContracts3.Invoices.Request.RecordPayment.Transaction?

        public init(comment: String? = nil, transaction: ChargebeeContracts3.Invoices.Request.RecordPayment.Transaction? = nil) {
            self.comment = comment
            self.transaction = transaction
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Delete: Hashable, Sendable, Form.Coded {
        public var comment: String?
        public var claimCredits: Bool?

        public init(comment: String? = nil, claimCredits: Bool? = nil) {
            self.comment = comment
            self.claimCredits = claimCredits
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct ResumeDunningHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ResumeDunning: Hashable, Sendable, Form.Coded {
        public var comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct RecordTaxWithheldHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake)
    public struct RecordTaxWithheld: Hashable, Sendable, Form.Coded {
        public var taxWithheld: ChargebeeContracts3.Invoices.Request.RecordTaxWithheld.TaxWithheld?

        public init(taxWithheld: ChargebeeContracts3.Invoices.Request.RecordTaxWithheld.TaxWithheld? = nil) {
            self.taxWithheld = taxWithheld
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct ResendEinvoiceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct RemoveTaxWithheldHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake)
    public struct RemoveTaxWithheld: Hashable, Sendable, Form.Coded {
        public var taxWithheld: ChargebeeContracts3.Invoices.Request.RemoveTaxWithheld.TaxWithheld?

        public init(taxWithheld: ChargebeeContracts3.Invoices.Request.RemoveTaxWithheld.TaxWithheld? = nil) {
            self.taxWithheld = taxWithheld
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct RemovePaymentScheduleSchemeHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RemovePaymentScheduleScheme: Hashable, Sendable, Form.Coded {
        public var comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct CollectPaymentHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CollectPayment: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var authorizationTransactionId: String?
        public var paymentSourceId: String?
        public var comment: String?
        public var paymentInitiator: ChargebeeContracts3.Invoices.Request.CollectPayment.PaymentInitiator?

        public init(
            amount: Int64? = nil,
            authorizationTransactionId: String? = nil,
            paymentSourceId: String? = nil,
            comment: String? = nil,
            paymentInitiator: ChargebeeContracts3.Invoices.Request.CollectPayment.PaymentInitiator? = nil
        ) {
            self.amount = amount
            self.authorizationTransactionId = authorizationTransactionId
            self.paymentSourceId = paymentSourceId
            self.comment = comment
            self.paymentInitiator = paymentInitiator
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct SyncUsagesHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct RefundHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake)
    public struct Refund: Hashable, Sendable, Form.Coded {
        public var refundAmount: Int64?
        public var comment: String?
        public var customerNotes: String?
        public var creditNote: ChargebeeContracts3.Invoices.Request.Refund.CreditNote?

        public init(refundAmount: Int64? = nil, comment: String? = nil, customerNotes: String? = nil, creditNote: ChargebeeContracts3.Invoices.Request.Refund.CreditNote? = nil) {
            self.refundAmount = refundAmount
            self.comment = comment
            self.customerNotes = customerNotes
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct RecordRefundHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake)
    public struct RecordRefund: Hashable, Sendable, Form.Coded {
        public var comment: String?
        public var customerNotes: String?
        public var transaction: ChargebeeContracts3.Invoices.Request.RecordRefund.Transaction?
        public var creditNote: ChargebeeContracts3.Invoices.Request.RecordRefund.CreditNote?

        public init(
            comment: String? = nil,
            customerNotes: String? = nil,
            transaction: ChargebeeContracts3.Invoices.Request.RecordRefund.Transaction? = nil,
            creditNote: ChargebeeContracts3.Invoices.Request.RecordRefund.CreditNote? = nil
        ) {
            self.comment = comment
            self.customerNotes = customerNotes
            self.transaction = transaction
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    public struct PdfHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Pdf: Hashable, Sendable, Form.Coded {
        public var dispositionType: ChargebeeContracts3.Invoices.Request.Pdf.DispositionType?

        public init(dispositionType: ChargebeeContracts3.Invoices.Request.Pdf.DispositionType? = nil) {
            self.dispositionType = dispositionType
        }
    }
}

extension ChargebeeContracts3.Invoices {
    public enum Reply {}
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteLineItems: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveCreditNote: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice
        public var creditNote: Chargebee.CreditNote

        @inline(never)
        public init(invoice: Chargebee.Invoice, creditNote: Chargebee.CreditNote) {
            self.invoice = invoice
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemovePayment: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice
        public var transaction: Chargebee.Transaction

        @inline(never)
        public init(invoice: Chargebee.Invoice, transaction: Chargebee.Transaction) {
            self.invoice = invoice
            self.transaction = transaction
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopDunning: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPayments: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyPaymentScheduleScheme: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Void: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice
        public var creditNote: Chargebee.CreditNote?

        @inline(never)
        public init(invoice: Chargebee.Invoice, creditNote: Chargebee.CreditNote? = nil) {
            self.invoice = invoice
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddCharge: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendEinvoice: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WriteOff: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice
        public var creditNote: Chargebee.CreditNote

        @inline(never)
        public init(invoice: Chargebee.Invoice, creditNote: Chargebee.CreditNote) {
            self.invoice = invoice
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddChargeItem: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PauseDunning: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts3.Invoices.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts3.Invoices.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoidBeforeCapture: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice
        public var creditNote: Chargebee.CreditNote?

        @inline(never)
        public init(invoice: Chargebee.Invoice, creditNote: Chargebee.CreditNote? = nil) {
            self.invoice = invoice
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Close: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplyCredits: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendEmail: Hashable, Sendable, JSON.Coded {
        public var emailLogs: [Chargebee.EmailLog]

        public init(emailLogs: [Chargebee.EmailLog]) {
            self.emailLogs = emailLogs
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDetails: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecordPayment: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice
        public var transaction: Chargebee.Transaction

        @inline(never)
        public init(invoice: Chargebee.Invoice, transaction: Chargebee.Transaction) {
            self.invoice = invoice
            self.transaction = transaction
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResumeDunning: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecordTaxWithheld: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResendEinvoice: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveTaxWithheld: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemovePaymentScheduleScheme: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CollectPayment: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice
        public var transaction: Chargebee.Transaction

        @inline(never)
        public init(invoice: Chargebee.Invoice, transaction: Chargebee.Transaction) {
            self.invoice = invoice
            self.transaction = transaction
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyncUsages: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refund: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice
        public var transaction: Chargebee.Transaction
        public var creditNote: Chargebee.CreditNote?

        @inline(never)
        public init(invoice: Chargebee.Invoice, transaction: Chargebee.Transaction, creditNote: Chargebee.CreditNote? = nil) {
            self.invoice = invoice
            self.transaction = transaction
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecordRefund: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice
        public var transaction: Chargebee.Transaction?
        public var creditNote: Chargebee.CreditNote?

        @inline(never)
        public init(invoice: Chargebee.Invoice, transaction: Chargebee.Transaction? = nil, creditNote: Chargebee.CreditNote? = nil) {
            self.invoice = invoice
            self.transaction = transaction
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pdf: Hashable, Sendable, JSON.Coded {
        public var download: Chargebee.Download

        public init(download: Chargebee.Download) {
            self.download = download
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.DeleteLineItemsHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.DeleteLineItemsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.DeleteLineItems {
    @Form(keys: .snake)
    public struct LineItems: Hashable, Sendable, Form.Coded {
        public var id: [String]?

        public init(id: [String]? = nil) {
            self.id = id
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.RemoveCreditNoteHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.RemoveCreditNoteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.RemoveCreditNote {
    @Form(keys: .snake)
    public struct CreditNote: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.RemovePaymentHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.RemovePaymentHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.RemovePayment {
    @Form(keys: .snake)
    public struct Transaction: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.StopDunningHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.StopDunningHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ApplyPaymentsHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.ApplyPaymentsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ApplyPayments {
    @Form(keys: .snake)
    public struct Transactions: Hashable, Sendable, Form.Coded {
        public var id: [String]?
        public var amount: [Int64]?

        public init(id: [String]? = nil, amount: [Int64]? = nil) {
            self.id = id
            self.amount = amount
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ApplyPaymentScheduleSchemeHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.ApplyPaymentScheduleSchemeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.VoidHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.VoidHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.AddChargeHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.AddChargeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.AddCharge.AvalaraSaleType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.AddCharge {
    public enum AvalaraSaleType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case wholesale
        case retail
        case consumed
        case vendorUse = "vendor_use"
    }
}

extension ChargebeeContracts3.Invoices.Request.AddCharge {
    @Form(keys: .snake)
    public struct LineItem: Hashable, Sendable, Form.Coded {
        public var dateFrom: Int64?
        public var dateTo: Int64?

        public init(dateFrom: Int64? = nil, dateTo: Int64? = nil) {
            self.dateFrom = dateFrom
            self.dateTo = dateTo
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.SendEinvoiceHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.SendEinvoiceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.WriteOffHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.WriteOffHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.AddChargeItemHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.AddChargeItemHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.AddChargeItem.ItemTiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.AddChargeItem.ItemTiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts3.Invoices.Request.AddChargeItem {
    @Form(keys: .snake)
    public struct ItemPrice: Hashable, Sendable, Form.Coded {
        public var itemPriceId: String
        public var quantity: Int32?
        public var quantityInDecimal: String?
        public var unitPrice: Int64?
        public var unitPriceInDecimal: String?
        public var dateFrom: Int64?
        public var dateTo: Int64?

        public init(
            itemPriceId: String,
            quantity: Int32? = nil,
            quantityInDecimal: String? = nil,
            unitPrice: Int64? = nil,
            unitPriceInDecimal: String? = nil,
            dateFrom: Int64? = nil,
            dateTo: Int64? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.unitPrice = unitPrice
            self.unitPriceInDecimal = unitPriceInDecimal
            self.dateFrom = dateFrom
            self.dateTo = dateTo
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.AddChargeItem {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts3.Invoices.Request.AddChargeItem.ItemTiers.PricingType]?
        public var packageSize: [Int32]?

        public init(
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil,
            pricingType: [ChargebeeContracts3.Invoices.Request.AddChargeItem.ItemTiers.PricingType]? = nil,
            packageSize: [Int32]? = nil
        ) {
            self.startingUnit = startingUnit
            self.endingUnit = endingUnit
            self.price = price
            self.startingUnitInDecimal = startingUnitInDecimal
            self.endingUnitInDecimal = endingUnitInDecimal
            self.priceInDecimal = priceInDecimal
            self.pricingType = pricingType
            self.packageSize = packageSize
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.PauseDunningHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.PauseDunningHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.SubscriptionId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.SubscriptionId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Recurring.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Recurring {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case paid
        case posted
        case paymentDue = "payment_due"
        case notPaid = "not_paid"
        case voided
        case pending
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case paid
        case posted
        case paymentDue = "payment_due"
        case notPaid = "not_paid"
        case voided
        case pending
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case paid
        case posted
        case paymentDue = "payment_due"
        case notPaid = "not_paid"
        case voided
        case pending
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case paid
        case posted
        case paymentDue = "payment_due"
        case notPaid = "not_paid"
        case voided
        case pending
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.PriceType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.PriceType.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.PriceType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.PriceType.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.PriceType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.PriceType {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.PriceType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.PriceType {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case exhausted
        case stopped
        case success
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case exhausted
        case stopped
        case success
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case exhausted
        case stopped
        case success
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case exhausted
        case stopped
        case success
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Channel.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Channel.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Channel.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Channel.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Channel {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Channel {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Channel {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Channel {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.SortBy.Asc {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.SortBy.Desc {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.SortBy {
    public enum Asc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case date
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.SortBy {
    public enum Desc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case date
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case scheduled
        case skipped
        case inProgress = "in_progress"
        case success
        case failed
        case registered
        case accepted
        case rejected
        case messageAcknowledgement = "message_acknowledgement"
        case inProcess = "in_process"
        case underQuery = "under_query"
        case conditionallyAccepted = "conditionally_accepted"
        case paid
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case scheduled
        case skipped
        case inProgress = "in_progress"
        case success
        case failed
        case registered
        case accepted
        case rejected
        case messageAcknowledgement = "message_acknowledgement"
        case inProcess = "in_process"
        case underQuery = "under_query"
        case conditionallyAccepted = "conditionally_accepted"
        case paid
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case scheduled
        case skipped
        case inProgress = "in_progress"
        case success
        case failed
        case registered
        case accepted
        case rejected
        case messageAcknowledgement = "message_acknowledgement"
        case inProcess = "in_process"
        case underQuery = "under_query"
        case conditionallyAccepted = "conditionally_accepted"
        case paid
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case scheduled
        case skipped
        case inProgress = "in_progress"
        case success
        case failed
        case registered
        case accepted
        case rejected
        case messageAcknowledgement = "message_acknowledgement"
        case inProcess = "in_process"
        case underQuery = "under_query"
        case conditionallyAccepted = "conditionally_accepted"
        case paid
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice.Status.Is?
        public var isNot: ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice.Status.IsNot?
        public var `in`: ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice.Status.In?
        public var notIn: ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice.Status.NotIn?

        public init(
            is: ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice.Status.Is? = nil,
            isNot: ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice.Status.IsNot? = nil,
            in: ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice.Status.In? = nil,
            notIn: ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct Id: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var `in`: String?
        public var notIn: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, in: String? = nil, notIn: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct SubscriptionId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts3.Invoices.Request.ListQuery.SubscriptionId.IsPresent?
        public var `in`: String?
        public var notIn: String?

        public init(
            is: String? = nil,
            isNot: String? = nil,
            startsWith: String? = nil,
            isPresent: ChargebeeContracts3.Invoices.Request.ListQuery.SubscriptionId.IsPresent? = nil,
            in: String? = nil,
            notIn: String? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct CustomerId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var `in`: String?
        public var notIn: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, in: String? = nil, notIn: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct Recurring: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts3.Invoices.Request.ListQuery.Recurring.Is?

        public init(is: ChargebeeContracts3.Invoices.Request.ListQuery.Recurring.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts3.Invoices.Request.ListQuery.Status.Is?
        public var isNot: ChargebeeContracts3.Invoices.Request.ListQuery.Status.IsNot?
        public var `in`: ChargebeeContracts3.Invoices.Request.ListQuery.Status.In?
        public var notIn: ChargebeeContracts3.Invoices.Request.ListQuery.Status.NotIn?

        public init(
            is: ChargebeeContracts3.Invoices.Request.ListQuery.Status.Is? = nil,
            isNot: ChargebeeContracts3.Invoices.Request.ListQuery.Status.IsNot? = nil,
            in: ChargebeeContracts3.Invoices.Request.ListQuery.Status.In? = nil,
            notIn: ChargebeeContracts3.Invoices.Request.ListQuery.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct PriceType: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts3.Invoices.Request.ListQuery.PriceType.Is?
        public var isNot: ChargebeeContracts3.Invoices.Request.ListQuery.PriceType.IsNot?
        public var `in`: ChargebeeContracts3.Invoices.Request.ListQuery.PriceType.In?
        public var notIn: ChargebeeContracts3.Invoices.Request.ListQuery.PriceType.NotIn?

        public init(
            is: ChargebeeContracts3.Invoices.Request.ListQuery.PriceType.Is? = nil,
            isNot: ChargebeeContracts3.Invoices.Request.ListQuery.PriceType.IsNot? = nil,
            in: ChargebeeContracts3.Invoices.Request.ListQuery.PriceType.In? = nil,
            notIn: ChargebeeContracts3.Invoices.Request.ListQuery.PriceType.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct Date: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var on: String?
        public var between: String?

        public init(after: String? = nil, before: String? = nil, on: String? = nil, between: String? = nil) {
            self.after = after
            self.before = before
            self.on = on
            self.between = between
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct PaidAt: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var on: String?
        public var between: String?

        public init(after: String? = nil, before: String? = nil, on: String? = nil, between: String? = nil) {
            self.after = after
            self.before = before
            self.on = on
            self.between = between
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct Total: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var lt: String?
        public var lte: String?
        public var gt: String?
        public var gte: String?
        public var between: String?

        public init(is: String? = nil, isNot: String? = nil, lt: String? = nil, lte: String? = nil, gt: String? = nil, gte: String? = nil, between: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.lt = lt
            self.lte = lte
            self.gt = gt
            self.gte = gte
            self.between = between
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct AmountPaid: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var lt: String?
        public var lte: String?
        public var gt: String?
        public var gte: String?
        public var between: String?

        public init(is: String? = nil, isNot: String? = nil, lt: String? = nil, lte: String? = nil, gt: String? = nil, gte: String? = nil, between: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.lt = lt
            self.lte = lte
            self.gt = gt
            self.gte = gte
            self.between = between
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct AmountAdjusted: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var lt: String?
        public var lte: String?
        public var gt: String?
        public var gte: String?
        public var between: String?

        public init(is: String? = nil, isNot: String? = nil, lt: String? = nil, lte: String? = nil, gt: String? = nil, gte: String? = nil, between: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.lt = lt
            self.lte = lte
            self.gt = gt
            self.gte = gte
            self.between = between
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct CreditsApplied: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var lt: String?
        public var lte: String?
        public var gt: String?
        public var gte: String?
        public var between: String?

        public init(is: String? = nil, isNot: String? = nil, lt: String? = nil, lte: String? = nil, gt: String? = nil, gte: String? = nil, between: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.lt = lt
            self.lte = lte
            self.gt = gt
            self.gte = gte
            self.between = between
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct AmountDue: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var lt: String?
        public var lte: String?
        public var gt: String?
        public var gte: String?
        public var between: String?

        public init(is: String? = nil, isNot: String? = nil, lt: String? = nil, lte: String? = nil, gt: String? = nil, gte: String? = nil, between: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.lt = lt
            self.lte = lte
            self.gt = gt
            self.gte = gte
            self.between = between
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct DunningStatus: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus.Is?
        public var isNot: ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus.IsNot?
        public var `in`: ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus.In?
        public var notIn: ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus.NotIn?
        public var isPresent: ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus.IsPresent?

        public init(
            is: ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus.Is? = nil,
            isNot: ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus.IsNot? = nil,
            in: ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus.In? = nil,
            notIn: ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus.NotIn? = nil,
            isPresent: ChargebeeContracts3.Invoices.Request.ListQuery.DunningStatus.IsPresent? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct PaymentOwner: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var `in`: String?
        public var notIn: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, in: String? = nil, notIn: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var on: String?
        public var between: String?

        public init(after: String? = nil, before: String? = nil, on: String? = nil, between: String? = nil) {
            self.after = after
            self.before = before
            self.on = on
            self.between = between
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct Channel: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts3.Invoices.Request.ListQuery.Channel.Is?
        public var isNot: ChargebeeContracts3.Invoices.Request.ListQuery.Channel.IsNot?
        public var `in`: ChargebeeContracts3.Invoices.Request.ListQuery.Channel.In?
        public var notIn: ChargebeeContracts3.Invoices.Request.ListQuery.Channel.NotIn?

        public init(
            is: ChargebeeContracts3.Invoices.Request.ListQuery.Channel.Is? = nil,
            isNot: ChargebeeContracts3.Invoices.Request.ListQuery.Channel.IsNot? = nil,
            in: ChargebeeContracts3.Invoices.Request.ListQuery.Channel.In? = nil,
            notIn: ChargebeeContracts3.Invoices.Request.ListQuery.Channel.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct VoidedAt: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var on: String?
        public var between: String?

        public init(after: String? = nil, before: String? = nil, on: String? = nil, between: String? = nil) {
            self.after = after
            self.before = before
            self.on = on
            self.between = between
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct VoidReasonCode: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var `in`: String?
        public var notIn: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, in: String? = nil, notIn: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct SortBy: Hashable, Sendable, Form.Coded {
        public var asc: ChargebeeContracts3.Invoices.Request.ListQuery.SortBy.Asc?
        public var desc: ChargebeeContracts3.Invoices.Request.ListQuery.SortBy.Desc?
        @Remaining
        public var additional: [String: String]

        public init(
            asc: ChargebeeContracts3.Invoices.Request.ListQuery.SortBy.Asc? = nil,
            desc: ChargebeeContracts3.Invoices.Request.ListQuery.SortBy.Desc? = nil,
            additional: [String: String] = [:]
        ) {
            self.asc = asc
            self.desc = desc
            self.additional = additional
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct Exclude: Hashable, Sendable, Form.Coded {
        public var `in`: String?

        public init(in: String? = nil) {
            self.`in` = `in`
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListQuery {
    @Form(keys: .snake)
    public struct Einvoice: Hashable, Sendable, Form.Coded {
        public var status: ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice.Status?

        public init(status: ChargebeeContracts3.Invoices.Request.ListQuery.Einvoice.Status? = nil) {
            self.status = status
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ListHeaders {
    public static var names: [String] {
        ["chargebee-request-origin-device", "chargebee-request-origin-user", "chargebee-request-origin-user-encoded", "chargebee-request-origin-ip", "chargebee-business-entity-id"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice

        @inline(never)
        public init(invoice: Chargebee.Invoice) {
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.VoidBeforeCaptureHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.VoidBeforeCaptureHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.VoidBeforeCapture.InvoiceAction {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.VoidBeforeCapture {
    public enum InvoiceAction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case void
        case writeOff = "write_off"
    }
}

extension ChargebeeContracts3.Invoices.Request.CloseHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.CloseHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.Close.NotesToRemove.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.Close.NotesToRemove {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer
        case subscription
        case coupon
        case planItemPrice = "plan_item_price"
        case addonItemPrice = "addon_item_price"
        case chargeItemPrice = "charge_item_price"
    }
}

extension ChargebeeContracts3.Invoices.Request.Close {
    @Form(keys: .snake)
    public struct NotesToRemove: Hashable, Sendable, Form.Coded {
        public var entityType: [ChargebeeContracts3.Invoices.Request.Close.NotesToRemove.EntityType]?
        public var entityId: [String]?

        public init(entityType: [ChargebeeContracts3.Invoices.Request.Close.NotesToRemove.EntityType]? = nil, entityId: [String]? = nil) {
            self.entityType = entityType
            self.entityId = entityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ApplyCreditsHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.ApplyCreditsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ApplyCredits {
    @Form(keys: .snake)
    public struct CreditNotes: Hashable, Sendable, Form.Coded {
        public var id: [String]?
        public var amount: [Int64]?
        public var appliedAt: [Int64]?

        public init(id: [String]? = nil, amount: [Int64]? = nil, appliedAt: [Int64]? = nil) {
            self.id = id
            self.amount = amount
            self.appliedAt = appliedAt
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.SendEmailHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
            "Prefer",
            "chargebee-request-id",
            "chargebee-async-callback-url",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            prefer: values.prefer,
            chargebeeRequestId: values.chargebeeRequestId,
            chargebeeAsyncCallbackUrl: values.chargebeeAsyncCallbackUrl,
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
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
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.SendEmailHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Prefer")
        public var prefer: String
        @Named("chargebee-request-id")
        public var chargebeeRequestId: String
        @Named("chargebee-async-callback-url")
        public var chargebeeAsyncCallbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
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
        ) {
            self.prefer = prefer
            self.chargebeeRequestId = chargebeeRequestId
            self.chargebeeAsyncCallbackUrl = chargebeeAsyncCallbackUrl
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.GetHeaders {
    public static var names: [String] {
        ["chargebee-request-origin-device", "chargebee-request-origin-user", "chargebee-request-origin-user-encoded", "chargebee-request-origin-ip", "chargebee-business-entity-id"]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.UpdateDetailsHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.UpdateDetailsHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.UpdateDetails.BillingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.UpdateDetails.BillingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts3.Invoices.Request.UpdateDetails.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.UpdateDetails.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts3.Invoices.Request.UpdateDetails {
    @Form(keys: .snake)
    public struct BillingAddress: Hashable, Sendable, Form.Coded {
        public var firstName: String?
        public var lastName: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var company: String?
        public var phone: String?
        public var line1: String?
        public var line2: String?
        public var line3: String?
        public var city: String?
        public var stateCode: String?
        public var state: String?
        public var zip: String?
        public var country: String?
        public var validationStatus: ChargebeeContracts3.Invoices.Request.UpdateDetails.BillingAddress.ValidationStatus?

        public init(
            firstName: String? = nil,
            lastName: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            company: String? = nil,
            phone: String? = nil,
            line1: String? = nil,
            line2: String? = nil,
            line3: String? = nil,
            city: String? = nil,
            stateCode: String? = nil,
            state: String? = nil,
            zip: String? = nil,
            country: String? = nil,
            validationStatus: ChargebeeContracts3.Invoices.Request.UpdateDetails.BillingAddress.ValidationStatus? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.company = company
            self.phone = phone
            self.line1 = line1
            self.line2 = line2
            self.line3 = line3
            self.city = city
            self.stateCode = stateCode
            self.state = state
            self.zip = zip
            self.country = country
            self.validationStatus = validationStatus
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.UpdateDetails {
    @Form(keys: .snake)
    public struct ShippingAddress: Hashable, Sendable, Form.Coded {
        public var firstName: String?
        public var lastName: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var company: String?
        public var phone: String?
        public var line1: String?
        public var line2: String?
        public var line3: String?
        public var city: String?
        public var stateCode: String?
        public var state: String?
        public var zip: String?
        public var country: String?
        public var validationStatus: ChargebeeContracts3.Invoices.Request.UpdateDetails.ShippingAddress.ValidationStatus?

        public init(
            firstName: String? = nil,
            lastName: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            company: String? = nil,
            phone: String? = nil,
            line1: String? = nil,
            line2: String? = nil,
            line3: String? = nil,
            city: String? = nil,
            stateCode: String? = nil,
            state: String? = nil,
            zip: String? = nil,
            country: String? = nil,
            validationStatus: ChargebeeContracts3.Invoices.Request.UpdateDetails.ShippingAddress.ValidationStatus? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.company = company
            self.phone = phone
            self.line1 = line1
            self.line2 = line2
            self.line3 = line3
            self.city = city
            self.stateCode = stateCode
            self.state = state
            self.zip = zip
            self.country = country
            self.validationStatus = validationStatus
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.UpdateDetails {
    @Form(keys: .snake)
    public struct StatementDescriptor: Hashable, Sendable, Form.Coded {
        public var descriptor: String?

        public init(descriptor: String? = nil) {
            self.descriptor = descriptor
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.RecordPaymentHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.RecordPaymentHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.RecordPayment.Transaction.PaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.RecordPayment.Transaction.Status {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.RecordPayment.Transaction {
    public enum PaymentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cash
        case check
        case bankTransfer = "bank_transfer"
        case other
        case custom
    }
}

extension ChargebeeContracts3.Invoices.Request.RecordPayment.Transaction {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case success
        case failure
        case lateFailure = "late_failure"
    }
}

extension ChargebeeContracts3.Invoices.Request.RecordPayment {
    @Form(keys: .snake)
    public struct Transaction: Hashable, Sendable, Form.Coded {
        public var paymentMethod: ChargebeeContracts3.Invoices.Request.RecordPayment.Transaction.PaymentMethod
        public var amount: Int64?
        public var referenceNumber: String?
        public var customPaymentMethodId: String?
        public var idAtGateway: String?
        public var status: ChargebeeContracts3.Invoices.Request.RecordPayment.Transaction.Status?
        public var date: Int64?
        public var errorCode: String?
        public var errorText: String?

        public init(
            paymentMethod: ChargebeeContracts3.Invoices.Request.RecordPayment.Transaction.PaymentMethod,
            amount: Int64? = nil,
            referenceNumber: String? = nil,
            customPaymentMethodId: String? = nil,
            idAtGateway: String? = nil,
            status: ChargebeeContracts3.Invoices.Request.RecordPayment.Transaction.Status? = nil,
            date: Int64? = nil,
            errorCode: String? = nil,
            errorText: String? = nil
        ) {
            self.paymentMethod = paymentMethod
            self.amount = amount
            self.referenceNumber = referenceNumber
            self.customPaymentMethodId = customPaymentMethodId
            self.idAtGateway = idAtGateway
            self.status = status
            self.date = date
            self.errorCode = errorCode
            self.errorText = errorText
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.DeleteHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ResumeDunningHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.ResumeDunningHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.RecordTaxWithheldHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.RecordTaxWithheldHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.RecordTaxWithheld {
    @Form(keys: .snake)
    public struct TaxWithheld: Hashable, Sendable, Form.Coded {
        public var amount: Int64
        public var referenceNumber: String?
        public var date: Int64?
        public var description: String?

        public init(amount: Int64, referenceNumber: String? = nil, date: Int64? = nil, description: String? = nil) {
            self.amount = amount
            self.referenceNumber = referenceNumber
            self.date = date
            self.description = description
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.ResendEinvoiceHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.ResendEinvoiceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.RemoveTaxWithheldHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.RemoveTaxWithheldHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.RemoveTaxWithheld {
    @Form(keys: .snake)
    public struct TaxWithheld: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.RemovePaymentScheduleSchemeHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.RemovePaymentScheduleSchemeHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.CollectPaymentHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.CollectPaymentHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.CollectPayment.PaymentInitiator {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.CollectPayment {
    public enum PaymentInitiator: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer
        case merchant
    }
}

extension ChargebeeContracts3.Invoices.Request.SyncUsagesHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.SyncUsagesHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.RefundHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.RefundHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.Refund.CreditNote.ReasonCode {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.Refund.CreditNote {
    public enum ReasonCode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case productUnsatisfactory = "product_unsatisfactory"
        case serviceUnsatisfactory = "service_unsatisfactory"
        case orderChange = "order_change"
        case orderCancellation = "order_cancellation"
        case waiver
        case other
    }
}

extension ChargebeeContracts3.Invoices.Request.Refund {
    @Form(keys: .snake)
    public struct CreditNote: Hashable, Sendable, Form.Coded {
        public var reasonCode: ChargebeeContracts3.Invoices.Request.Refund.CreditNote.ReasonCode?
        public var createReasonCode: String?

        public init(reasonCode: ChargebeeContracts3.Invoices.Request.Refund.CreditNote.ReasonCode? = nil, createReasonCode: String? = nil) {
            self.reasonCode = reasonCode
            self.createReasonCode = createReasonCode
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.RecordRefundHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.RecordRefundHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.RecordRefund.Transaction.PaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.RecordRefund.Transaction {
    public enum PaymentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cash
        case check
        case chargeback
        case bankTransfer = "bank_transfer"
        case other
        case custom
    }
}

extension ChargebeeContracts3.Invoices.Request.RecordRefund.CreditNote.ReasonCode {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.RecordRefund.CreditNote {
    public enum ReasonCode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargeback
        case productUnsatisfactory = "product_unsatisfactory"
        case serviceUnsatisfactory = "service_unsatisfactory"
        case orderChange = "order_change"
        case orderCancellation = "order_cancellation"
        case waiver
        case other
    }
}

extension ChargebeeContracts3.Invoices.Request.RecordRefund {
    @Form(keys: .snake)
    public struct Transaction: Hashable, Sendable, Form.Coded {
        public var paymentMethod: ChargebeeContracts3.Invoices.Request.RecordRefund.Transaction.PaymentMethod
        public var date: Int64
        public var amount: Int64?
        public var referenceNumber: String?
        public var customPaymentMethodId: String?

        public init(
            paymentMethod: ChargebeeContracts3.Invoices.Request.RecordRefund.Transaction.PaymentMethod,
            date: Int64,
            amount: Int64? = nil,
            referenceNumber: String? = nil,
            customPaymentMethodId: String? = nil
        ) {
            self.paymentMethod = paymentMethod
            self.date = date
            self.amount = amount
            self.referenceNumber = referenceNumber
            self.customPaymentMethodId = customPaymentMethodId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.RecordRefund {
    @Form(keys: .snake)
    public struct CreditNote: Hashable, Sendable, Form.Coded {
        public var reasonCode: ChargebeeContracts3.Invoices.Request.RecordRefund.CreditNote.ReasonCode?
        public var createReasonCode: String?

        public init(reasonCode: ChargebeeContracts3.Invoices.Request.RecordRefund.CreditNote.ReasonCode? = nil, createReasonCode: String? = nil) {
            self.reasonCode = reasonCode
            self.createReasonCode = createReasonCode
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.PdfHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts3.Invoices.Request.PdfHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("chargebee-request-origin-device")
        public var chargebeeRequestOriginDevice: String?
        @Named("chargebee-request-origin-user")
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-user-encoded")
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        @Named("chargebee-request-origin-ip")
        public var chargebeeRequestOriginIp: String?
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts3.Invoices.Request.Pdf.DispositionType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.Invoices.Request.Pdf {
    public enum DispositionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case attachment
        case inline
    }
}
