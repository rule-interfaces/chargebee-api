public import Chargebee_Types
public import Chargebee_Types_2
public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ChargebeeContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            var importOrder: ChargebeeContracts4.Orders.ImportOrder { get }
            func list(
                _ query: ChargebeeContracts4.Orders.Request.ListQuery,
                _ headers: ChargebeeContracts4.Orders.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.List
            func create(
                _ headers: ChargebeeContracts4.Orders.Request.CreateHeaders,
                _ request: ChargebeeContracts4.Orders.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Create
            func assignOrderNumber(
                orderId: String,
                _ headers: ChargebeeContracts4.Orders.Request.AssignOrderNumberHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.AssignOrderNumber
            func resend(
                orderId: String,
                _ headers: ChargebeeContracts4.Orders.Request.ResendHeaders,
                _ request: ChargebeeContracts4.Orders.Request.Resend
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Resend
            func reopen(
                orderId: String,
                _ headers: ChargebeeContracts4.Orders.Request.ReopenHeaders,
                _ request: ChargebeeContracts4.Orders.Request.Reopen
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Reopen
            func cancel(
                orderId: String,
                _ headers: ChargebeeContracts4.Orders.Request.CancelHeaders,
                _ request: ChargebeeContracts4.Orders.Request.Cancel
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Cancel
            func get(orderId: String, _ headers: ChargebeeContracts4.Orders.Request.GetHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Get
            func update(
                orderId: String,
                _ headers: ChargebeeContracts4.Orders.Request.UpdateHeaders,
                _ request: ChargebeeContracts4.Orders.Request.Update
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Update
            func delete(orderId: String, _ headers: ChargebeeContracts4.Orders.Request.DeleteHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.Delete
            func createRefundableCreditNote(
                orderId: String,
                _ headers: ChargebeeContracts4.Orders.Request.CreateRefundableCreditNoteHeaders,
                _ request: ChargebeeContracts4.Orders.Request.CreateRefundableCreditNote
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Orders.Reply.CreateRefundableCreditNote
        }
    }
}

extension ChargebeeContracts4.Orders: HTTP.Interface {}

extension ChargebeeContracts4.Orders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/orders"
        HTTP.Query.form(ChargebeeContracts4.Orders.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts4.Orders.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts4.Orders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/orders"
        HTTP.Header.record(ChargebeeContracts4.Orders.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Orders.Request.Create.self)
    }
}

extension ChargebeeContracts4.Orders.AssignOrderNumber: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/orders"
        \.orderId
        "assign_order_number"
        HTTP.Header.record(ChargebeeContracts4.Orders.Request.AssignOrderNumberHeaders.self)
    }
}

extension ChargebeeContracts4.Orders.Resend: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/orders"
        \.orderId
        "resend"
        HTTP.Header.record(ChargebeeContracts4.Orders.Request.ResendHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Orders.Request.Resend.self)
    }
}

extension ChargebeeContracts4.Orders.Reopen: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/orders"
        \.orderId
        "reopen"
        HTTP.Header.record(ChargebeeContracts4.Orders.Request.ReopenHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Orders.Request.Reopen.self)
    }
}

extension ChargebeeContracts4.Orders.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/orders"
        \.orderId
        "cancel"
        HTTP.Header.record(ChargebeeContracts4.Orders.Request.CancelHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Orders.Request.Cancel.self)
    }
}

extension ChargebeeContracts4.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/orders"
        \.orderId
        HTTP.Header.record(ChargebeeContracts4.Orders.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts4.Orders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("api/v2/orders/import_order")
        "api/v2/orders"
        \.orderId
        HTTP.Header.record(ChargebeeContracts4.Orders.Request.UpdateHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Orders.Request.Update.self)
    }
}

extension ChargebeeContracts4.Orders.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/orders"
        \.orderId
        "delete"
        HTTP.Header.record(ChargebeeContracts4.Orders.Request.DeleteHeaders.self)
    }
}

extension ChargebeeContracts4.Orders.CreateRefundableCreditNote: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/orders"
        \.orderId
        "create_refundable_credit_note"
        HTTP.Header.record(ChargebeeContracts4.Orders.Request.CreateRefundableCreditNoteHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Orders.Request.CreateRefundableCreditNote.self)
    }
}

extension ChargebeeContracts4.Orders {
    public enum Request {}
}

extension ChargebeeContracts4.Orders.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var includeDeleted: Bool?
        public var excludeDeletedCreditNotes: Bool?
        public var id: ChargebeeContracts4.Orders.Request.ListQuery.Id?
        public var invoiceId: ChargebeeContracts4.Orders.Request.ListQuery.InvoiceId?
        public var subscriptionId: ChargebeeContracts4.Orders.Request.ListQuery.SubscriptionId?
        public var status: ChargebeeContracts4.Orders.Request.ListQuery.Status?
        public var shippingDate: ChargebeeContracts4.Orders.Request.ListQuery.ShippingDate?
        public var shippedAt: ChargebeeContracts4.Orders.Request.ListQuery.ShippedAt?
        public var orderType: ChargebeeContracts4.Orders.Request.ListQuery.OrderType?
        public var orderDate: ChargebeeContracts4.Orders.Request.ListQuery.OrderDate?
        public var paidOn: ChargebeeContracts4.Orders.Request.ListQuery.PaidOn?
        public var updatedAt: ChargebeeContracts4.Orders.Request.ListQuery.UpdatedAt?
        public var createdAt: ChargebeeContracts4.Orders.Request.ListQuery.CreatedAt?
        public var resentStatus: ChargebeeContracts4.Orders.Request.ListQuery.ResentStatus?
        public var isResent: ChargebeeContracts4.Orders.Request.ListQuery.IsResent?
        public var originalOrderId: ChargebeeContracts4.Orders.Request.ListQuery.OriginalOrderId?
        public var sortBy: ChargebeeContracts4.Orders.Request.ListQuery.SortBy?

        @inline(never)
        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            includeDeleted: Bool? = nil,
            excludeDeletedCreditNotes: Bool? = nil,
            id: ChargebeeContracts4.Orders.Request.ListQuery.Id? = nil,
            invoiceId: ChargebeeContracts4.Orders.Request.ListQuery.InvoiceId? = nil,
            subscriptionId: ChargebeeContracts4.Orders.Request.ListQuery.SubscriptionId? = nil,
            status: ChargebeeContracts4.Orders.Request.ListQuery.Status? = nil,
            shippingDate: ChargebeeContracts4.Orders.Request.ListQuery.ShippingDate? = nil,
            shippedAt: ChargebeeContracts4.Orders.Request.ListQuery.ShippedAt? = nil,
            orderType: ChargebeeContracts4.Orders.Request.ListQuery.OrderType? = nil,
            orderDate: ChargebeeContracts4.Orders.Request.ListQuery.OrderDate? = nil,
            paidOn: ChargebeeContracts4.Orders.Request.ListQuery.PaidOn? = nil,
            updatedAt: ChargebeeContracts4.Orders.Request.ListQuery.UpdatedAt? = nil,
            createdAt: ChargebeeContracts4.Orders.Request.ListQuery.CreatedAt? = nil,
            resentStatus: ChargebeeContracts4.Orders.Request.ListQuery.ResentStatus? = nil,
            isResent: ChargebeeContracts4.Orders.Request.ListQuery.IsResent? = nil,
            originalOrderId: ChargebeeContracts4.Orders.Request.ListQuery.OriginalOrderId? = nil,
            sortBy: ChargebeeContracts4.Orders.Request.ListQuery.SortBy? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.includeDeleted = includeDeleted
            self.excludeDeletedCreditNotes = excludeDeletedCreditNotes
            self.id = id
            self.invoiceId = invoiceId
            self.subscriptionId = subscriptionId
            self.status = status
            self.shippingDate = shippingDate
            self.shippedAt = shippedAt
            self.orderType = orderType
            self.orderDate = orderDate
            self.paidOn = paidOn
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.resentStatus = resentStatus
            self.isResent = isResent
            self.originalOrderId = originalOrderId
            self.sortBy = sortBy
        }
    }
}

extension ChargebeeContracts4.Orders.Request {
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

extension ChargebeeContracts4.Orders.Request {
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

extension ChargebeeContracts4.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var invoiceId: String
        public var id: String?
        public var status: ChargebeeContracts4.Orders.Request.Create.Status?
        public var referenceId: String?
        public var fulfillmentStatus: String?
        public var note: String?
        public var trackingId: String?
        public var trackingUrl: String?
        public var batchId: String?

        public init(
            invoiceId: String,
            id: String? = nil,
            status: ChargebeeContracts4.Orders.Request.Create.Status? = nil,
            referenceId: String? = nil,
            fulfillmentStatus: String? = nil,
            note: String? = nil,
            trackingId: String? = nil,
            trackingUrl: String? = nil,
            batchId: String? = nil
        ) {
            self.invoiceId = invoiceId
            self.id = id
            self.status = status
            self.referenceId = referenceId
            self.fulfillmentStatus = fulfillmentStatus
            self.note = note
            self.trackingId = trackingId
            self.trackingUrl = trackingUrl
            self.batchId = batchId
        }
    }
}

extension ChargebeeContracts4.Orders.Request {
    public struct AssignOrderNumberHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts4.Orders.Request {
    public struct ResendHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts4.Orders.Request {
    @Form(keys: .snake)
    public struct Resend: Hashable, Sendable, Form.Coded {
        public var shippingDate: Int64?
        public var resendReason: String?
        public var orderLineItems: ChargebeeContracts4.Orders.Request.Resend.OrderLineItems?

        public init(shippingDate: Int64? = nil, resendReason: String? = nil, orderLineItems: ChargebeeContracts4.Orders.Request.Resend.OrderLineItems? = nil) {
            self.shippingDate = shippingDate
            self.resendReason = resendReason
            self.orderLineItems = orderLineItems
        }
    }
}

extension ChargebeeContracts4.Orders.Request {
    public struct ReopenHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts4.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Reopen: Hashable, Sendable, Form.Coded {
        public var voidCancellationCreditNotes: Bool?

        public init(voidCancellationCreditNotes: Bool? = nil) {
            self.voidCancellationCreditNotes = voidCancellationCreditNotes
        }
    }
}

extension ChargebeeContracts4.Orders.Request {
    public struct CancelHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts4.Orders.Request {
    @Form(keys: .snake)
    public struct Cancel: Hashable, Sendable, Form.Coded {
        public var cancellationReason: ChargebeeContracts4.Orders.Request.Cancel.CancellationReason
        public var customerNotes: String?
        public var comment: String?
        public var cancelledAt: Int64?
        public var creditNote: ChargebeeContracts4.Orders.Request.Cancel.CreditNote?

        public init(
            cancellationReason: ChargebeeContracts4.Orders.Request.Cancel.CancellationReason,
            customerNotes: String? = nil,
            comment: String? = nil,
            cancelledAt: Int64? = nil,
            creditNote: ChargebeeContracts4.Orders.Request.Cancel.CreditNote? = nil
        ) {
            self.cancellationReason = cancellationReason
            self.customerNotes = customerNotes
            self.comment = comment
            self.cancelledAt = cancelledAt
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts4.Orders.Request {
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

extension ChargebeeContracts4.Orders.Request {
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

extension ChargebeeContracts4.Orders.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var referenceId: String?
        public var batchId: String?
        public var note: String?
        public var shippingDate: Int64?
        public var orderDate: Int64?
        public var cancelledAt: Int64?
        public var cancellationReason: ChargebeeContracts4.Orders.Request.Update.CancellationReason?
        public var shippedAt: Int64?
        public var deliveredAt: Int64?
        public var trackingUrl: String?
        public var trackingId: String?
        public var shipmentCarrier: String?
        public var fulfillmentStatus: String?
        public var status: ChargebeeContracts4.Orders.Request.Update.Status?
        public var shippingAddress: ChargebeeContracts4.Orders.Request.Update.ShippingAddress?
        public var orderLineItems: ChargebeeContracts4.Orders.Request.Update.OrderLineItems?

        public init(
            referenceId: String? = nil,
            batchId: String? = nil,
            note: String? = nil,
            shippingDate: Int64? = nil,
            orderDate: Int64? = nil,
            cancelledAt: Int64? = nil,
            cancellationReason: ChargebeeContracts4.Orders.Request.Update.CancellationReason? = nil,
            shippedAt: Int64? = nil,
            deliveredAt: Int64? = nil,
            trackingUrl: String? = nil,
            trackingId: String? = nil,
            shipmentCarrier: String? = nil,
            fulfillmentStatus: String? = nil,
            status: ChargebeeContracts4.Orders.Request.Update.Status? = nil,
            shippingAddress: ChargebeeContracts4.Orders.Request.Update.ShippingAddress? = nil,
            orderLineItems: ChargebeeContracts4.Orders.Request.Update.OrderLineItems? = nil
        ) {
            self.referenceId = referenceId
            self.batchId = batchId
            self.note = note
            self.shippingDate = shippingDate
            self.orderDate = orderDate
            self.cancelledAt = cancelledAt
            self.cancellationReason = cancellationReason
            self.shippedAt = shippedAt
            self.deliveredAt = deliveredAt
            self.trackingUrl = trackingUrl
            self.trackingId = trackingId
            self.shipmentCarrier = shipmentCarrier
            self.fulfillmentStatus = fulfillmentStatus
            self.status = status
            self.shippingAddress = shippingAddress
            self.orderLineItems = orderLineItems
        }
    }
}

extension ChargebeeContracts4.Orders.Request {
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

extension ChargebeeContracts4.Orders.Request {
    public struct CreateRefundableCreditNoteHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts4.Orders.Request {
    @Form(keys: .snake)
    public struct CreateRefundableCreditNote: Hashable, Sendable, Form.Coded {
        public var customerNotes: String?
        public var comment: String?
        public var creditNote: ChargebeeContracts4.Orders.Request.CreateRefundableCreditNote.CreditNote?

        public init(customerNotes: String? = nil, comment: String? = nil, creditNote: ChargebeeContracts4.Orders.Request.CreateRefundableCreditNote.CreditNote? = nil) {
            self.customerNotes = customerNotes
            self.comment = comment
            self.creditNote = creditNote
        }
    }
}

extension ChargebeeContracts4.Orders {
    public enum Reply {}
}

extension ChargebeeContracts4.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts4.Orders.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts4.Orders.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts4.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var order: Chargebee.Order

        @inline(never)
        public init(order: Chargebee.Order) {
            self.order = order
        }
    }
}

extension ChargebeeContracts4.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignOrderNumber: Hashable, Sendable, JSON.Coded {
        public var order: Chargebee.Order

        @inline(never)
        public init(order: Chargebee.Order) {
            self.order = order
        }
    }
}

extension ChargebeeContracts4.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resend: Hashable, Sendable, JSON.Coded {
        public var order: Chargebee.Order

        @inline(never)
        public init(order: Chargebee.Order) {
            self.order = order
        }
    }
}

extension ChargebeeContracts4.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reopen: Hashable, Sendable, JSON.Coded {
        public var order: Chargebee.Order

        @inline(never)
        public init(order: Chargebee.Order) {
            self.order = order
        }
    }
}

extension ChargebeeContracts4.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cancel: Hashable, Sendable, JSON.Coded {
        public var order: Chargebee.Order

        @inline(never)
        public init(order: Chargebee.Order) {
            self.order = order
        }
    }
}

extension ChargebeeContracts4.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var order: Chargebee.Order

        @inline(never)
        public init(order: Chargebee.Order) {
            self.order = order
        }
    }
}

extension ChargebeeContracts4.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var order: Chargebee.Order

        @inline(never)
        public init(order: Chargebee.Order) {
            self.order = order
        }
    }
}

extension ChargebeeContracts4.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var order: Chargebee.Order

        @inline(never)
        public init(order: Chargebee.Order) {
            self.order = order
        }
    }
}

extension ChargebeeContracts4.Orders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRefundableCreditNote: Hashable, Sendable, JSON.Coded {
        public var order: Chargebee.Order

        @inline(never)
        public init(order: Chargebee.Order) {
            self.order = order
        }
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case processing
        case complete
        case cancelled
        case voided
        case queued
        case awaitingShipment = "awaiting_shipment"
        case onHold = "on_hold"
        case delivered
        case shipped
        case partiallyDelivered = "partially_delivered"
        case returned
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case processing
        case complete
        case cancelled
        case voided
        case queued
        case awaitingShipment = "awaiting_shipment"
        case onHold = "on_hold"
        case delivered
        case shipped
        case partiallyDelivered = "partially_delivered"
        case returned
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case processing
        case complete
        case cancelled
        case voided
        case queued
        case awaitingShipment = "awaiting_shipment"
        case onHold = "on_hold"
        case delivered
        case shipped
        case partiallyDelivered = "partially_delivered"
        case returned
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case processing
        case complete
        case cancelled
        case voided
        case queued
        case awaitingShipment = "awaiting_shipment"
        case onHold = "on_hold"
        case delivered
        case shipped
        case partiallyDelivered = "partially_delivered"
        case returned
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.OrderType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.OrderType.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.OrderType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.OrderType.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.OrderType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case manual
        case systemGenerated = "system_generated"
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.OrderType {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case manual
        case systemGenerated = "system_generated"
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.OrderType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case manual
        case systemGenerated = "system_generated"
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.OrderType {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case manual
        case systemGenerated = "system_generated"
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.ResentStatus.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.ResentStatus.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.ResentStatus.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.ResentStatus.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.ResentStatus {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fullyResent = "fully_resent"
        case partiallyResent = "partially_resent"
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.ResentStatus {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fullyResent = "fully_resent"
        case partiallyResent = "partially_resent"
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.ResentStatus {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fullyResent = "fully_resent"
        case partiallyResent = "partially_resent"
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.ResentStatus {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fullyResent = "fully_resent"
        case partiallyResent = "partially_resent"
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.IsResent.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.IsResent {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.SortBy.Asc {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.SortBy.Desc {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.SortBy {
    public enum Asc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery.SortBy {
    public enum Desc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery {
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

extension ChargebeeContracts4.Orders.Request.ListQuery {
    @Form(keys: .snake)
    public struct InvoiceId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts4.Orders.Request.ListQuery {
    @Form(keys: .snake)
    public struct SubscriptionId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
        }
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts4.Orders.Request.ListQuery.Status.Is?
        public var isNot: ChargebeeContracts4.Orders.Request.ListQuery.Status.IsNot?
        public var `in`: ChargebeeContracts4.Orders.Request.ListQuery.Status.In?
        public var notIn: ChargebeeContracts4.Orders.Request.ListQuery.Status.NotIn?

        public init(
            is: ChargebeeContracts4.Orders.Request.ListQuery.Status.Is? = nil,
            isNot: ChargebeeContracts4.Orders.Request.ListQuery.Status.IsNot? = nil,
            in: ChargebeeContracts4.Orders.Request.ListQuery.Status.In? = nil,
            notIn: ChargebeeContracts4.Orders.Request.ListQuery.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery {
    @Form(keys: .snake)
    public struct ShippingDate: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts4.Orders.Request.ListQuery {
    @Form(keys: .snake)
    public struct ShippedAt: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts4.Orders.Request.ListQuery {
    @Form(keys: .snake)
    public struct OrderType: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts4.Orders.Request.ListQuery.OrderType.Is?
        public var isNot: ChargebeeContracts4.Orders.Request.ListQuery.OrderType.IsNot?
        public var `in`: ChargebeeContracts4.Orders.Request.ListQuery.OrderType.In?
        public var notIn: ChargebeeContracts4.Orders.Request.ListQuery.OrderType.NotIn?

        public init(
            is: ChargebeeContracts4.Orders.Request.ListQuery.OrderType.Is? = nil,
            isNot: ChargebeeContracts4.Orders.Request.ListQuery.OrderType.IsNot? = nil,
            in: ChargebeeContracts4.Orders.Request.ListQuery.OrderType.In? = nil,
            notIn: ChargebeeContracts4.Orders.Request.ListQuery.OrderType.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery {
    @Form(keys: .snake)
    public struct OrderDate: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts4.Orders.Request.ListQuery {
    @Form(keys: .snake)
    public struct PaidOn: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts4.Orders.Request.ListQuery {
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

extension ChargebeeContracts4.Orders.Request.ListQuery {
    @Form(keys: .snake)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts4.Orders.Request.ListQuery {
    @Form(keys: .snake)
    public struct ResentStatus: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts4.Orders.Request.ListQuery.ResentStatus.Is?
        public var isNot: ChargebeeContracts4.Orders.Request.ListQuery.ResentStatus.IsNot?
        public var `in`: ChargebeeContracts4.Orders.Request.ListQuery.ResentStatus.In?
        public var notIn: ChargebeeContracts4.Orders.Request.ListQuery.ResentStatus.NotIn?

        public init(
            is: ChargebeeContracts4.Orders.Request.ListQuery.ResentStatus.Is? = nil,
            isNot: ChargebeeContracts4.Orders.Request.ListQuery.ResentStatus.IsNot? = nil,
            in: ChargebeeContracts4.Orders.Request.ListQuery.ResentStatus.In? = nil,
            notIn: ChargebeeContracts4.Orders.Request.ListQuery.ResentStatus.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery {
    @Form(keys: .snake)
    public struct IsResent: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts4.Orders.Request.ListQuery.IsResent.Is?

        public init(is: ChargebeeContracts4.Orders.Request.ListQuery.IsResent.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery {
    @Form(keys: .snake)
    public struct OriginalOrderId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
        }
    }
}

extension ChargebeeContracts4.Orders.Request.ListQuery {
    @Form(keys: .snake)
    public struct SortBy: Hashable, Sendable, Form.Coded {
        public var asc: ChargebeeContracts4.Orders.Request.ListQuery.SortBy.Asc?
        public var desc: ChargebeeContracts4.Orders.Request.ListQuery.SortBy.Desc?
        @Remaining
        public var additional: [String: String]

        public init(asc: ChargebeeContracts4.Orders.Request.ListQuery.SortBy.Asc? = nil, desc: ChargebeeContracts4.Orders.Request.ListQuery.SortBy.Desc? = nil, additional: [String: String] = [:]) {
            self.asc = asc
            self.desc = desc
            self.additional = additional
        }
    }
}

extension ChargebeeContracts4.Orders.Request.ListHeaders {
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

extension ChargebeeContracts4.Orders.Request.ListHeaders {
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

extension ChargebeeContracts4.Orders.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var order: Chargebee.Order

        @inline(never)
        public init(order: Chargebee.Order) {
            self.order = order
        }
    }
}

extension ChargebeeContracts4.Orders.Request.CreateHeaders {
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

extension ChargebeeContracts4.Orders.Request.CreateHeaders {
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

extension ChargebeeContracts4.Orders.Request.Create.Status {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.Create {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case processing
        case complete
        case cancelled
        case voided
    }
}

extension ChargebeeContracts4.Orders.Request.AssignOrderNumberHeaders {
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

extension ChargebeeContracts4.Orders.Request.AssignOrderNumberHeaders {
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

extension ChargebeeContracts4.Orders.Request.ResendHeaders {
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

extension ChargebeeContracts4.Orders.Request.ResendHeaders {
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

extension ChargebeeContracts4.Orders.Request.Resend {
    @Form(keys: .snake)
    public struct OrderLineItems: Hashable, Sendable, Form.Coded {
        public var id: [String]?
        public var fulfillmentQuantity: [Int32]?

        public init(id: [String]? = nil, fulfillmentQuantity: [Int32]? = nil) {
            self.id = id
            self.fulfillmentQuantity = fulfillmentQuantity
        }
    }
}

extension ChargebeeContracts4.Orders.Request.ReopenHeaders {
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

extension ChargebeeContracts4.Orders.Request.ReopenHeaders {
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

extension ChargebeeContracts4.Orders.Request.CancelHeaders {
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

extension ChargebeeContracts4.Orders.Request.CancelHeaders {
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

extension ChargebeeContracts4.Orders.Request.Cancel.CancellationReason {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.Cancel {
    public enum CancellationReason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case shippingCutOffPassed = "shipping_cut_off_passed"
        case productUnsatisfactory = "product_unsatisfactory"
        case thirdPartyCancellation = "third_party_cancellation"
        case productNotRequired = "product_not_required"
        case deliveryDateMissed = "delivery_date_missed"
        case alternativeFound = "alternative_found"
        case invoiceWrittenOff = "invoice_written_off"
        case invoiceVoided = "invoice_voided"
        case fraudulentTransaction = "fraudulent_transaction"
        case paymentDeclined = "payment_declined"
        case subscriptionCancelled = "subscription_cancelled"
        case productNotAvailable = "product_not_available"
        case others
        case orderResent = "order_resent"
    }
}

extension ChargebeeContracts4.Orders.Request.Cancel {
    @Form(keys: .snake)
    public struct CreditNote: Hashable, Sendable, Form.Coded {
        public var total: Int64?

        public init(total: Int64? = nil) {
            self.total = total
        }
    }
}

extension ChargebeeContracts4.Orders.Request.GetHeaders {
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

extension ChargebeeContracts4.Orders.Request.GetHeaders {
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

extension ChargebeeContracts4.Orders.Request.UpdateHeaders {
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

extension ChargebeeContracts4.Orders.Request.UpdateHeaders {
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

extension ChargebeeContracts4.Orders.Request.Update.CancellationReason {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.Update.Status {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.Update.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.Update.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Orders.Request.Update.OrderLineItems.Status {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.Update.OrderLineItems {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case queued
        case awaitingShipment = "awaiting_shipment"
        case onHold = "on_hold"
        case delivered
        case shipped
        case partiallyDelivered = "partially_delivered"
        case returned
        case cancelled
    }
}

extension ChargebeeContracts4.Orders.Request.Update {
    public enum CancellationReason: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case shippingCutOffPassed = "shipping_cut_off_passed"
        case productUnsatisfactory = "product_unsatisfactory"
        case thirdPartyCancellation = "third_party_cancellation"
        case productNotRequired = "product_not_required"
        case deliveryDateMissed = "delivery_date_missed"
        case alternativeFound = "alternative_found"
        case invoiceWrittenOff = "invoice_written_off"
        case invoiceVoided = "invoice_voided"
        case fraudulentTransaction = "fraudulent_transaction"
        case paymentDeclined = "payment_declined"
        case subscriptionCancelled = "subscription_cancelled"
        case productNotAvailable = "product_not_available"
        case others
        case orderResent = "order_resent"
    }
}

extension ChargebeeContracts4.Orders.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case new
        case processing
        case complete
        case cancelled
        case voided
        case queued
        case awaitingShipment = "awaiting_shipment"
        case onHold = "on_hold"
        case delivered
        case shipped
        case partiallyDelivered = "partially_delivered"
        case returned
    }
}

extension ChargebeeContracts4.Orders.Request.Update {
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
        public var validationStatus: ChargebeeContracts4.Orders.Request.Update.ShippingAddress.ValidationStatus?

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
            validationStatus: ChargebeeContracts4.Orders.Request.Update.ShippingAddress.ValidationStatus? = nil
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

extension ChargebeeContracts4.Orders.Request.Update {
    @Form(keys: .snake)
    public struct OrderLineItems: Hashable, Sendable, Form.Coded {
        public var id: [String]?
        public var status: [ChargebeeContracts4.Orders.Request.Update.OrderLineItems.Status]?
        public var sku: [String]?

        public init(id: [String]? = nil, status: [ChargebeeContracts4.Orders.Request.Update.OrderLineItems.Status]? = nil, sku: [String]? = nil) {
            self.id = id
            self.status = status
            self.sku = sku
        }
    }
}

extension ChargebeeContracts4.Orders.Request.DeleteHeaders {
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

extension ChargebeeContracts4.Orders.Request.DeleteHeaders {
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

extension ChargebeeContracts4.Orders.Request.CreateRefundableCreditNoteHeaders {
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

extension ChargebeeContracts4.Orders.Request.CreateRefundableCreditNoteHeaders {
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

extension ChargebeeContracts4.Orders.Request.CreateRefundableCreditNote.CreditNote.ReasonCode {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Orders.Request.CreateRefundableCreditNote.CreditNote {
    public enum ReasonCode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension ChargebeeContracts4.Orders.Request.CreateRefundableCreditNote {
    @Form(keys: .snake)
    public struct CreditNote: Hashable, Sendable, Form.Coded {
        public var reasonCode: ChargebeeContracts4.Orders.Request.CreateRefundableCreditNote.CreditNote.ReasonCode
        public var total: Int64

        public init(reasonCode: ChargebeeContracts4.Orders.Request.CreateRefundableCreditNote.CreditNote.ReasonCode, total: Int64) {
            self.reasonCode = reasonCode
            self.total = total
        }
    }
}
