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
    public struct CreditNotes: CreditNotes.Interface, Sendable {
        public protocol Interface {
            var importCreditNote: ChargebeeContracts3.CreditNotes.ImportCreditNote { get }
            var downloadEinvoice: ChargebeeContracts3.CreditNotes.DownloadEinvoice { get }
            func recordRefund(
                creditNoteId: String,
                _ headers: ChargebeeContracts3.CreditNotes.Request.RecordRefundHeaders,
                _ request: ChargebeeContracts3.CreditNotes.Request.RecordRefund
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.RecordRefund
            func delete(
                creditNoteId: String,
                _ headers: ChargebeeContracts3.CreditNotes.Request.DeleteHeaders,
                _ request: ChargebeeContracts3.CreditNotes.Request.Delete
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.Delete
            func pdf(
                creditNoteId: String,
                _ headers: ChargebeeContracts3.CreditNotes.Request.PdfHeaders,
                _ request: ChargebeeContracts3.CreditNotes.Request.Pdf
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.Pdf
            func sendEinvoice(
                creditNoteId: String,
                _ headers: ChargebeeContracts3.CreditNotes.Request.SendEinvoiceHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.SendEinvoice
            func void(
                creditNoteId: String,
                _ headers: ChargebeeContracts3.CreditNotes.Request.VoidHeaders,
                _ request: ChargebeeContracts3.CreditNotes.Request.Void
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.Void
            func refund(
                creditNoteId: String,
                _ headers: ChargebeeContracts3.CreditNotes.Request.RefundHeaders,
                _ request: ChargebeeContracts3.CreditNotes.Request.Refund
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.Refund
            func list(
                _ query: ChargebeeContracts3.CreditNotes.Request.ListQuery,
                _ headers: ChargebeeContracts3.CreditNotes.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.List
            func create(
                _ headers: ChargebeeContracts3.CreditNotes.Request.CreateHeaders,
                _ request: ChargebeeContracts3.CreditNotes.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.Create
            func update(
                creditNoteId: String,
                _ headers: ChargebeeContracts3.CreditNotes.Request.UpdateHeaders,
                _ request: ChargebeeContracts3.CreditNotes.Request.Update
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.Update
            func resendEinvoice(
                creditNoteId: String,
                _ headers: ChargebeeContracts3.CreditNotes.Request.ResendEinvoiceHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.ResendEinvoice
            func removeTaxWithheldRefund(
                creditNoteId: String,
                _ headers: ChargebeeContracts3.CreditNotes.Request.RemoveTaxWithheldRefundHeaders,
                _ request: ChargebeeContracts3.CreditNotes.Request.RemoveTaxWithheldRefund
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.RemoveTaxWithheldRefund
            func get(
                creditNoteId: String,
                _ query: ChargebeeContracts3.CreditNotes.Request.GetQuery,
                _ headers: ChargebeeContracts3.CreditNotes.Request.GetHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.Get
            func sendEmail(creditNoteId: String, _ headers: ChargebeeContracts3.CreditNotes.Request.SendEmailHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts3.CreditNotes.Reply.SendEmail
        }
    }
}

extension ChargebeeContracts3.CreditNotes: HTTP.Interface {}

extension ChargebeeContracts3.CreditNotes.RecordRefund: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/credit_notes"
        \.creditNoteId
        "record_refund"
        HTTP.Header.record(ChargebeeContracts3.CreditNotes.Request.RecordRefundHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.CreditNotes.Request.RecordRefund.self)
    }
}

extension ChargebeeContracts3.CreditNotes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/credit_notes"
        \.creditNoteId
        "delete"
        HTTP.Header.record(ChargebeeContracts3.CreditNotes.Request.DeleteHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.CreditNotes.Request.Delete.self)
    }
}

extension ChargebeeContracts3.CreditNotes.Pdf: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/credit_notes"
        \.creditNoteId
        "pdf"
        HTTP.Header.record(ChargebeeContracts3.CreditNotes.Request.PdfHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.CreditNotes.Request.Pdf.self)
    }
}

extension ChargebeeContracts3.CreditNotes.SendEinvoice: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/credit_notes"
        \.creditNoteId
        "send_einvoice"
        HTTP.Header.record(ChargebeeContracts3.CreditNotes.Request.SendEinvoiceHeaders.self)
    }
}

extension ChargebeeContracts3.CreditNotes.Void: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/credit_notes"
        \.creditNoteId
        "void"
        HTTP.Header.record(ChargebeeContracts3.CreditNotes.Request.VoidHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.CreditNotes.Request.Void.self)
    }
}

extension ChargebeeContracts3.CreditNotes.Refund: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/credit_notes"
        \.creditNoteId
        "refund"
        HTTP.Header.record(ChargebeeContracts3.CreditNotes.Request.RefundHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.CreditNotes.Request.Refund.self)
    }
}

extension ChargebeeContracts3.CreditNotes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/credit_notes"
        HTTP.Query.form(ChargebeeContracts3.CreditNotes.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts3.CreditNotes.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts3.CreditNotes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/credit_notes"
        HTTP.Header.record(ChargebeeContracts3.CreditNotes.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.CreditNotes.Request.Create.self)
    }
}

extension ChargebeeContracts3.CreditNotes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/credit_notes"
        \.creditNoteId
        "update"
        HTTP.Header.record(ChargebeeContracts3.CreditNotes.Request.UpdateHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.CreditNotes.Request.Update.self)
    }
}

extension ChargebeeContracts3.CreditNotes.ResendEinvoice: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/credit_notes"
        \.creditNoteId
        "resend_einvoice"
        HTTP.Header.record(ChargebeeContracts3.CreditNotes.Request.ResendEinvoiceHeaders.self)
    }
}

extension ChargebeeContracts3.CreditNotes.RemoveTaxWithheldRefund: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/credit_notes"
        \.creditNoteId
        "remove_tax_withheld_refund"
        HTTP.Header.record(ChargebeeContracts3.CreditNotes.Request.RemoveTaxWithheldRefundHeaders.self)
        HTTP.Body.form(ChargebeeContracts3.CreditNotes.Request.RemoveTaxWithheldRefund.self)
    }
}

extension ChargebeeContracts3.CreditNotes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/credit_notes"
        \.creditNoteId
        HTTP.Query.form(ChargebeeContracts3.CreditNotes.Request.GetQuery.self)
        HTTP.Header.record(ChargebeeContracts3.CreditNotes.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts3.CreditNotes.SendEmail: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/credit_notes"
        \.creditNoteId
        "send_email"
        HTTP.Header.record(ChargebeeContracts3.CreditNotes.Request.SendEmailHeaders.self)
    }
}

extension ChargebeeContracts3.CreditNotes {
    public enum Request {}
}

extension ChargebeeContracts3.CreditNotes.Request {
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

extension ChargebeeContracts3.CreditNotes.Request {
    @Form(keys: .snake)
    public struct RecordRefund: Hashable, Sendable, Form.Coded {
        public var refundReasonCode: String?
        public var comment: String?
        public var transaction: ChargebeeContracts3.CreditNotes.Request.RecordRefund.Transaction?

        public init(refundReasonCode: String? = nil, comment: String? = nil, transaction: ChargebeeContracts3.CreditNotes.Request.RecordRefund.Transaction? = nil) {
            self.refundReasonCode = refundReasonCode
            self.comment = comment
            self.transaction = transaction
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request {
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

extension ChargebeeContracts3.CreditNotes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Delete: Hashable, Sendable, Form.Coded {
        public var comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request {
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

extension ChargebeeContracts3.CreditNotes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Pdf: Hashable, Sendable, Form.Coded {
        public var dispositionType: ChargebeeContracts3.CreditNotes.Request.Pdf.DispositionType?

        public init(dispositionType: ChargebeeContracts3.CreditNotes.Request.Pdf.DispositionType? = nil) {
            self.dispositionType = dispositionType
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request {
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

extension ChargebeeContracts3.CreditNotes.Request {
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

extension ChargebeeContracts3.CreditNotes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Void: Hashable, Sendable, Form.Coded {
        public var comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request {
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

extension ChargebeeContracts3.CreditNotes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Refund: Hashable, Sendable, Form.Coded {
        public var refundAmount: Int64?
        public var customerNotes: String?
        public var refundReasonCode: String?

        public init(refundAmount: Int64? = nil, customerNotes: String? = nil, refundReasonCode: String? = nil) {
            self.refundAmount = refundAmount
            self.customerNotes = customerNotes
            self.refundReasonCode = refundReasonCode
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var includeDeleted: Bool?
        public var id: ChargebeeContracts3.CreditNotes.Request.ListQuery.Id?
        public var customerId: ChargebeeContracts3.CreditNotes.Request.ListQuery.CustomerId?
        public var subscriptionId: ChargebeeContracts3.CreditNotes.Request.ListQuery.SubscriptionId?
        public var referenceInvoiceId: ChargebeeContracts3.CreditNotes.Request.ListQuery.ReferenceInvoiceId?
        public var type: ChargebeeContracts3.CreditNotes.Request.ListQuery.TypeValue?
        public var reasonCode: ChargebeeContracts3.CreditNotes.Request.ListQuery.ReasonCode?
        public var createReasonCode: ChargebeeContracts3.CreditNotes.Request.ListQuery.CreateReasonCode?
        public var status: ChargebeeContracts3.CreditNotes.Request.ListQuery.Status?
        public var date: ChargebeeContracts3.CreditNotes.Request.ListQuery.Date?
        public var total: ChargebeeContracts3.CreditNotes.Request.ListQuery.Total?
        public var priceType: ChargebeeContracts3.CreditNotes.Request.ListQuery.PriceType?
        public var amountAllocated: ChargebeeContracts3.CreditNotes.Request.ListQuery.AmountAllocated?
        public var amountRefunded: ChargebeeContracts3.CreditNotes.Request.ListQuery.AmountRefunded?
        public var amountAvailable: ChargebeeContracts3.CreditNotes.Request.ListQuery.AmountAvailable?
        public var voidedAt: ChargebeeContracts3.CreditNotes.Request.ListQuery.VoidedAt?
        public var updatedAt: ChargebeeContracts3.CreditNotes.Request.ListQuery.UpdatedAt?
        public var sortBy: ChargebeeContracts3.CreditNotes.Request.ListQuery.SortBy?
        public var channel: ChargebeeContracts3.CreditNotes.Request.ListQuery.Channel?
        public var einvoice: ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice?

        @inline(never)
        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            includeDeleted: Bool? = nil,
            id: ChargebeeContracts3.CreditNotes.Request.ListQuery.Id? = nil,
            customerId: ChargebeeContracts3.CreditNotes.Request.ListQuery.CustomerId? = nil,
            subscriptionId: ChargebeeContracts3.CreditNotes.Request.ListQuery.SubscriptionId? = nil,
            referenceInvoiceId: ChargebeeContracts3.CreditNotes.Request.ListQuery.ReferenceInvoiceId? = nil,
            type: ChargebeeContracts3.CreditNotes.Request.ListQuery.TypeValue? = nil,
            reasonCode: ChargebeeContracts3.CreditNotes.Request.ListQuery.ReasonCode? = nil,
            createReasonCode: ChargebeeContracts3.CreditNotes.Request.ListQuery.CreateReasonCode? = nil,
            status: ChargebeeContracts3.CreditNotes.Request.ListQuery.Status? = nil,
            date: ChargebeeContracts3.CreditNotes.Request.ListQuery.Date? = nil,
            total: ChargebeeContracts3.CreditNotes.Request.ListQuery.Total? = nil,
            priceType: ChargebeeContracts3.CreditNotes.Request.ListQuery.PriceType? = nil,
            amountAllocated: ChargebeeContracts3.CreditNotes.Request.ListQuery.AmountAllocated? = nil,
            amountRefunded: ChargebeeContracts3.CreditNotes.Request.ListQuery.AmountRefunded? = nil,
            amountAvailable: ChargebeeContracts3.CreditNotes.Request.ListQuery.AmountAvailable? = nil,
            voidedAt: ChargebeeContracts3.CreditNotes.Request.ListQuery.VoidedAt? = nil,
            updatedAt: ChargebeeContracts3.CreditNotes.Request.ListQuery.UpdatedAt? = nil,
            sortBy: ChargebeeContracts3.CreditNotes.Request.ListQuery.SortBy? = nil,
            channel: ChargebeeContracts3.CreditNotes.Request.ListQuery.Channel? = nil,
            einvoice: ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.includeDeleted = includeDeleted
            self.id = id
            self.customerId = customerId
            self.subscriptionId = subscriptionId
            self.referenceInvoiceId = referenceInvoiceId
            self.type = type
            self.reasonCode = reasonCode
            self.createReasonCode = createReasonCode
            self.status = status
            self.date = date
            self.total = total
            self.priceType = priceType
            self.amountAllocated = amountAllocated
            self.amountRefunded = amountRefunded
            self.amountAvailable = amountAvailable
            self.voidedAt = voidedAt
            self.updatedAt = updatedAt
            self.sortBy = sortBy
            self.channel = channel
            self.einvoice = einvoice
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request {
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

extension ChargebeeContracts3.CreditNotes.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts3.CreditNotes.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var type: ChargebeeContracts3.CreditNotes.Request.Create.TypeValue
        public var referenceInvoiceId: String?
        public var customerId: String?
        public var total: Int64?
        public var reasonCode: ChargebeeContracts3.CreditNotes.Request.Create.ReasonCode?
        public var createReasonCode: String?
        public var date: Int64?
        public var customerNotes: String?
        public var currencyCode: String?
        public var comment: String?
        public var lineItems: ChargebeeContracts3.CreditNotes.Request.Create.LineItems?
        @Remaining
        public var additional: [String: String]

        public init(
            type: ChargebeeContracts3.CreditNotes.Request.Create.TypeValue,
            referenceInvoiceId: String? = nil,
            customerId: String? = nil,
            total: Int64? = nil,
            reasonCode: ChargebeeContracts3.CreditNotes.Request.Create.ReasonCode? = nil,
            createReasonCode: String? = nil,
            date: Int64? = nil,
            customerNotes: String? = nil,
            currencyCode: String? = nil,
            comment: String? = nil,
            lineItems: ChargebeeContracts3.CreditNotes.Request.Create.LineItems? = nil,
            additional: [String: String] = [:]
        ) {
            self.type = type
            self.referenceInvoiceId = referenceInvoiceId
            self.customerId = customerId
            self.total = total
            self.reasonCode = reasonCode
            self.createReasonCode = createReasonCode
            self.date = date
            self.customerNotes = customerNotes
            self.currencyCode = currencyCode
            self.comment = comment
            self.lineItems = lineItems
            self.additional = additional
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts3.CreditNotes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var comment: String?
        @Remaining
        public var additional: [String: String]

        public init(comment: String? = nil, additional: [String: String] = [:]) {
            self.comment = comment
            self.additional = additional
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request {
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

extension ChargebeeContracts3.CreditNotes.Request {
    public struct RemoveTaxWithheldRefundHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts3.CreditNotes.Request {
    @Form(keys: .snake)
    public struct RemoveTaxWithheldRefund: Hashable, Sendable, Form.Coded {
        public var taxWithheld: ChargebeeContracts3.CreditNotes.Request.RemoveTaxWithheldRefund.TaxWithheld?

        public init(taxWithheld: ChargebeeContracts3.CreditNotes.Request.RemoveTaxWithheldRefund.TaxWithheld? = nil) {
            self.taxWithheld = taxWithheld
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request {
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

extension ChargebeeContracts3.CreditNotes.Request {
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

extension ChargebeeContracts3.CreditNotes.Request {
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

extension ChargebeeContracts3.CreditNotes {
    public enum Reply {}
}

extension ChargebeeContracts3.CreditNotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecordRefund: Hashable, Sendable, JSON.Coded {
        public var creditNote: Chargebee.CreditNote
        public var transaction: Chargebee.Transaction?

        @inline(never)
        public init(creditNote: Chargebee.CreditNote, transaction: Chargebee.Transaction? = nil) {
            self.creditNote = creditNote
            self.transaction = transaction
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var creditNote: Chargebee.CreditNote

        @inline(never)
        public init(creditNote: Chargebee.CreditNote) {
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pdf: Hashable, Sendable, JSON.Coded {
        public var download: Chargebee.Download

        public init(download: Chargebee.Download) {
            self.download = download
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendEinvoice: Hashable, Sendable, JSON.Coded {
        public var creditNote: Chargebee.CreditNote

        @inline(never)
        public init(creditNote: Chargebee.CreditNote) {
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Void: Hashable, Sendable, JSON.Coded {
        public var creditNote: Chargebee.CreditNote

        @inline(never)
        public init(creditNote: Chargebee.CreditNote) {
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refund: Hashable, Sendable, JSON.Coded {
        public var creditNote: Chargebee.CreditNote
        public var transaction: Chargebee.Transaction

        @inline(never)
        public init(creditNote: Chargebee.CreditNote, transaction: Chargebee.Transaction) {
            self.creditNote = creditNote
            self.transaction = transaction
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts3.CreditNotes.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts3.CreditNotes.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var creditNote: Chargebee.CreditNote
        public var invoice: Chargebee.Invoice?

        @inline(never)
        public init(creditNote: Chargebee.CreditNote, invoice: Chargebee.Invoice? = nil) {
            self.creditNote = creditNote
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var creditNote: Chargebee.CreditNote

        @inline(never)
        public init(creditNote: Chargebee.CreditNote) {
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResendEinvoice: Hashable, Sendable, JSON.Coded {
        public var creditNote: Chargebee.CreditNote

        @inline(never)
        public init(creditNote: Chargebee.CreditNote) {
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoveTaxWithheldRefund: Hashable, Sendable, JSON.Coded {
        public var creditNote: Chargebee.CreditNote

        @inline(never)
        public init(creditNote: Chargebee.CreditNote) {
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var creditNote: Chargebee.CreditNote

        @inline(never)
        public init(creditNote: Chargebee.CreditNote) {
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendEmail: Hashable, Sendable, JSON.Coded {
        public var emailLogs: [Chargebee.EmailLog]

        public init(emailLogs: [Chargebee.EmailLog]) {
            self.emailLogs = emailLogs
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request.RecordRefundHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.RecordRefundHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.RecordRefund.Transaction.PaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.RecordRefund.Transaction {
    public enum PaymentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cash
        case check
        case chargeback
        case bankTransfer = "bank_transfer"
        case other
        case custom
    }
}

extension ChargebeeContracts3.CreditNotes.Request.RecordRefund {
    @Form(keys: .snake)
    public struct Transaction: Hashable, Sendable, Form.Coded {
        public var paymentMethod: ChargebeeContracts3.CreditNotes.Request.RecordRefund.Transaction.PaymentMethod
        public var date: Int64
        public var id: String?
        public var amount: Int64?
        public var referenceNumber: String?
        public var customPaymentMethodId: String?

        public init(
            paymentMethod: ChargebeeContracts3.CreditNotes.Request.RecordRefund.Transaction.PaymentMethod,
            date: Int64,
            id: String? = nil,
            amount: Int64? = nil,
            referenceNumber: String? = nil,
            customPaymentMethodId: String? = nil
        ) {
            self.paymentMethod = paymentMethod
            self.date = date
            self.id = id
            self.amount = amount
            self.referenceNumber = referenceNumber
            self.customPaymentMethodId = customPaymentMethodId
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request.DeleteHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.DeleteHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.PdfHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.PdfHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.Pdf.DispositionType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.Pdf {
    public enum DispositionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case attachment
        case inline
    }
}

extension ChargebeeContracts3.CreditNotes.Request.SendEinvoiceHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.SendEinvoiceHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.VoidHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.VoidHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.RefundHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.RefundHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.SubscriptionId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.SubscriptionId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.ReferenceInvoiceId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.ReferenceInvoiceId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.TypeValue.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.TypeValue.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.TypeValue.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.TypeValue.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.TypeValue {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjustment
        case refundable
        case store
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.TypeValue {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjustment
        case refundable
        case store
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.TypeValue {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjustment
        case refundable
        case store
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.TypeValue {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjustment
        case refundable
        case store
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.ReasonCode.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.ReasonCode.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.ReasonCode.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.ReasonCode.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.ReasonCode {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case writeOff = "write_off"
        case subscriptionChange = "subscription_change"
        case subscriptionCancellation = "subscription_cancellation"
        case subscriptionPause = "subscription_pause"
        case chargeback
        case productUnsatisfactory = "product_unsatisfactory"
        case serviceUnsatisfactory = "service_unsatisfactory"
        case orderChange = "order_change"
        case orderCancellation = "order_cancellation"
        case waiver
        case other
        case fraudulent
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.ReasonCode {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case writeOff = "write_off"
        case subscriptionChange = "subscription_change"
        case subscriptionCancellation = "subscription_cancellation"
        case subscriptionPause = "subscription_pause"
        case chargeback
        case productUnsatisfactory = "product_unsatisfactory"
        case serviceUnsatisfactory = "service_unsatisfactory"
        case orderChange = "order_change"
        case orderCancellation = "order_cancellation"
        case waiver
        case other
        case fraudulent
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.ReasonCode {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case writeOff = "write_off"
        case subscriptionChange = "subscription_change"
        case subscriptionCancellation = "subscription_cancellation"
        case subscriptionPause = "subscription_pause"
        case chargeback
        case productUnsatisfactory = "product_unsatisfactory"
        case serviceUnsatisfactory = "service_unsatisfactory"
        case orderChange = "order_change"
        case orderCancellation = "order_cancellation"
        case waiver
        case other
        case fraudulent
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.ReasonCode {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case writeOff = "write_off"
        case subscriptionChange = "subscription_change"
        case subscriptionCancellation = "subscription_cancellation"
        case subscriptionPause = "subscription_pause"
        case chargeback
        case productUnsatisfactory = "product_unsatisfactory"
        case serviceUnsatisfactory = "service_unsatisfactory"
        case orderChange = "order_change"
        case orderCancellation = "order_cancellation"
        case waiver
        case other
        case fraudulent
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjusted
        case refunded
        case refundDue = "refund_due"
        case voided
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjusted
        case refunded
        case refundDue = "refund_due"
        case voided
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjusted
        case refunded
        case refundDue = "refund_due"
        case voided
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjusted
        case refunded
        case refundDue = "refund_due"
        case voided
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.PriceType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.PriceType.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.PriceType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.PriceType.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.PriceType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.PriceType {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.PriceType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.PriceType {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case taxExclusive = "tax_exclusive"
        case taxInclusive = "tax_inclusive"
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Channel.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Channel.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Channel.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Channel.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Channel {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Channel {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Channel {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Channel {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice.Status {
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

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice.Status {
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

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice.Status {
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

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice.Status {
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

extension ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice.Status.Is?
        public var isNot: ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice.Status.IsNot?
        public var `in`: ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice.Status.In?
        public var notIn: ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice.Status.NotIn?

        public init(
            is: ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice.Status.Is? = nil,
            isNot: ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice.Status.IsNot? = nil,
            in: ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice.Status.In? = nil,
            notIn: ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery {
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

extension ChargebeeContracts3.CreditNotes.Request.ListQuery {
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

extension ChargebeeContracts3.CreditNotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct SubscriptionId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts3.CreditNotes.Request.ListQuery.SubscriptionId.IsPresent?
        public var `in`: String?
        public var notIn: String?

        public init(
            is: String? = nil,
            isNot: String? = nil,
            startsWith: String? = nil,
            isPresent: ChargebeeContracts3.CreditNotes.Request.ListQuery.SubscriptionId.IsPresent? = nil,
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

extension ChargebeeContracts3.CreditNotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct ReferenceInvoiceId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts3.CreditNotes.Request.ListQuery.ReferenceInvoiceId.IsPresent?
        public var `in`: String?
        public var notIn: String?

        public init(
            is: String? = nil,
            isNot: String? = nil,
            startsWith: String? = nil,
            isPresent: ChargebeeContracts3.CreditNotes.Request.ListQuery.ReferenceInvoiceId.IsPresent? = nil,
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

extension ChargebeeContracts3.CreditNotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct TypeValue: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts3.CreditNotes.Request.ListQuery.TypeValue.Is?
        public var isNot: ChargebeeContracts3.CreditNotes.Request.ListQuery.TypeValue.IsNot?
        public var `in`: ChargebeeContracts3.CreditNotes.Request.ListQuery.TypeValue.In?
        public var notIn: ChargebeeContracts3.CreditNotes.Request.ListQuery.TypeValue.NotIn?

        public init(
            is: ChargebeeContracts3.CreditNotes.Request.ListQuery.TypeValue.Is? = nil,
            isNot: ChargebeeContracts3.CreditNotes.Request.ListQuery.TypeValue.IsNot? = nil,
            in: ChargebeeContracts3.CreditNotes.Request.ListQuery.TypeValue.In? = nil,
            notIn: ChargebeeContracts3.CreditNotes.Request.ListQuery.TypeValue.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct ReasonCode: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts3.CreditNotes.Request.ListQuery.ReasonCode.Is?
        public var isNot: ChargebeeContracts3.CreditNotes.Request.ListQuery.ReasonCode.IsNot?
        public var `in`: ChargebeeContracts3.CreditNotes.Request.ListQuery.ReasonCode.In?
        public var notIn: ChargebeeContracts3.CreditNotes.Request.ListQuery.ReasonCode.NotIn?

        public init(
            is: ChargebeeContracts3.CreditNotes.Request.ListQuery.ReasonCode.Is? = nil,
            isNot: ChargebeeContracts3.CreditNotes.Request.ListQuery.ReasonCode.IsNot? = nil,
            in: ChargebeeContracts3.CreditNotes.Request.ListQuery.ReasonCode.In? = nil,
            notIn: ChargebeeContracts3.CreditNotes.Request.ListQuery.ReasonCode.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct CreateReasonCode: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts3.CreditNotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts3.CreditNotes.Request.ListQuery.Status.Is?
        public var isNot: ChargebeeContracts3.CreditNotes.Request.ListQuery.Status.IsNot?
        public var `in`: ChargebeeContracts3.CreditNotes.Request.ListQuery.Status.In?
        public var notIn: ChargebeeContracts3.CreditNotes.Request.ListQuery.Status.NotIn?

        public init(
            is: ChargebeeContracts3.CreditNotes.Request.ListQuery.Status.Is? = nil,
            isNot: ChargebeeContracts3.CreditNotes.Request.ListQuery.Status.IsNot? = nil,
            in: ChargebeeContracts3.CreditNotes.Request.ListQuery.Status.In? = nil,
            notIn: ChargebeeContracts3.CreditNotes.Request.ListQuery.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery {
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

extension ChargebeeContracts3.CreditNotes.Request.ListQuery {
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

extension ChargebeeContracts3.CreditNotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct PriceType: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts3.CreditNotes.Request.ListQuery.PriceType.Is?
        public var isNot: ChargebeeContracts3.CreditNotes.Request.ListQuery.PriceType.IsNot?
        public var `in`: ChargebeeContracts3.CreditNotes.Request.ListQuery.PriceType.In?
        public var notIn: ChargebeeContracts3.CreditNotes.Request.ListQuery.PriceType.NotIn?

        public init(
            is: ChargebeeContracts3.CreditNotes.Request.ListQuery.PriceType.Is? = nil,
            isNot: ChargebeeContracts3.CreditNotes.Request.ListQuery.PriceType.IsNot? = nil,
            in: ChargebeeContracts3.CreditNotes.Request.ListQuery.PriceType.In? = nil,
            notIn: ChargebeeContracts3.CreditNotes.Request.ListQuery.PriceType.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct AmountAllocated: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts3.CreditNotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct AmountRefunded: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts3.CreditNotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct AmountAvailable: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts3.CreditNotes.Request.ListQuery {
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

extension ChargebeeContracts3.CreditNotes.Request.ListQuery {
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

extension ChargebeeContracts3.CreditNotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct SortBy: Hashable, Sendable, Form.Coded {
        public var asc: String?
        public var desc: String?
        @Remaining
        public var additional: [String: String]

        public init(asc: String? = nil, desc: String? = nil, additional: [String: String] = [:]) {
            self.asc = asc
            self.desc = desc
            self.additional = additional
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct Channel: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts3.CreditNotes.Request.ListQuery.Channel.Is?
        public var isNot: ChargebeeContracts3.CreditNotes.Request.ListQuery.Channel.IsNot?
        public var `in`: ChargebeeContracts3.CreditNotes.Request.ListQuery.Channel.In?
        public var notIn: ChargebeeContracts3.CreditNotes.Request.ListQuery.Channel.NotIn?

        public init(
            is: ChargebeeContracts3.CreditNotes.Request.ListQuery.Channel.Is? = nil,
            isNot: ChargebeeContracts3.CreditNotes.Request.ListQuery.Channel.IsNot? = nil,
            in: ChargebeeContracts3.CreditNotes.Request.ListQuery.Channel.In? = nil,
            notIn: ChargebeeContracts3.CreditNotes.Request.ListQuery.Channel.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListQuery {
    @Form(keys: .snake)
    public struct Einvoice: Hashable, Sendable, Form.Coded {
        public var status: ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice.Status?

        public init(status: ChargebeeContracts3.CreditNotes.Request.ListQuery.Einvoice.Status? = nil) {
            self.status = status
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request.ListHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.ListHeaders {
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

extension ChargebeeContracts3.CreditNotes.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var creditNote: Chargebee.CreditNote

        @inline(never)
        public init(creditNote: Chargebee.CreditNote) {
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request.CreateHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.CreateHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.Create.ReasonCode {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.Create.LineItems.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts3.CreditNotes.Request.Create.LineItems {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adhoc
        case planItemPrice = "plan_item_price"
        case addonItemPrice = "addon_item_price"
        case chargeItemPrice = "charge_item_price"
    }
}

extension ChargebeeContracts3.CreditNotes.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adjustment
        case refundable
        case store
    }
}

extension ChargebeeContracts3.CreditNotes.Request.Create {
    public enum ReasonCode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case productUnsatisfactory = "product_unsatisfactory"
        case serviceUnsatisfactory = "service_unsatisfactory"
        case orderChange = "order_change"
        case orderCancellation = "order_cancellation"
        case waiver
        case other
    }
}

extension ChargebeeContracts3.CreditNotes.Request.Create {
    @Form(keys: .snake)
    public struct LineItems: Hashable, Sendable, Form.Coded {
        public var referenceLineItemId: [String]?
        public var unitAmount: [Int64]?
        public var unitAmountInDecimal: [String]?
        public var quantity: [Int32]?
        public var quantityInDecimal: [String]?
        public var amount: [Int64]?
        public var dateFrom: [Int64]?
        public var dateTo: [Int64]?
        public var description: [String]?
        public var entityType: [ChargebeeContracts3.CreditNotes.Request.Create.LineItems.EntityType]?
        public var entityId: [String]?

        public init(
            referenceLineItemId: [String]? = nil,
            unitAmount: [Int64]? = nil,
            unitAmountInDecimal: [String]? = nil,
            quantity: [Int32]? = nil,
            quantityInDecimal: [String]? = nil,
            amount: [Int64]? = nil,
            dateFrom: [Int64]? = nil,
            dateTo: [Int64]? = nil,
            description: [String]? = nil,
            entityType: [ChargebeeContracts3.CreditNotes.Request.Create.LineItems.EntityType]? = nil,
            entityId: [String]? = nil
        ) {
            self.referenceLineItemId = referenceLineItemId
            self.unitAmount = unitAmount
            self.unitAmountInDecimal = unitAmountInDecimal
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.amount = amount
            self.dateFrom = dateFrom
            self.dateTo = dateTo
            self.description = description
            self.entityType = entityType
            self.entityId = entityId
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request.UpdateHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.UpdateHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.ResendEinvoiceHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.ResendEinvoiceHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.RemoveTaxWithheldRefundHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.RemoveTaxWithheldRefundHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.RemoveTaxWithheldRefund {
    @Form(keys: .snake)
    public struct TaxWithheld: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension ChargebeeContracts3.CreditNotes.Request.GetHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.GetHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.SendEmailHeaders {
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

extension ChargebeeContracts3.CreditNotes.Request.SendEmailHeaders {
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
