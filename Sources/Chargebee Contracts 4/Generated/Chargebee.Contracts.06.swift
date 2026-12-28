public import Chargebee_Types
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
    public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            var createAuthorization: ChargebeeContracts4.Transactions.CreateAuthorization { get }
            func list(
                _ query: ChargebeeContracts4.Transactions.Request.ListQuery,
                _ headers: ChargebeeContracts4.Transactions.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Transactions.Reply.List
            func reconcile(
                transactionId: String,
                _ headers: ChargebeeContracts4.Transactions.Request.ReconcileHeaders,
                _ request: ChargebeeContracts4.Transactions.Request.Reconcile
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Transactions.Reply.Reconcile
            func get(transactionId: String, _ headers: ChargebeeContracts4.Transactions.Request.GetHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts4.Transactions.Reply.Get
            func refund(
                transactionId: String,
                _ headers: ChargebeeContracts4.Transactions.Request.RefundHeaders,
                _ request: ChargebeeContracts4.Transactions.Request.Refund
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Transactions.Reply.Refund
            func recordRefund(
                transactionId: String,
                _ headers: ChargebeeContracts4.Transactions.Request.RecordRefundHeaders,
                _ request: ChargebeeContracts4.Transactions.Request.RecordRefund
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Transactions.Reply.RecordRefund
            func void(transactionId: String, _ headers: ChargebeeContracts4.Transactions.Request.VoidHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts4.Transactions.Reply.Void
            func deleteOfflineTransaction(
                transactionId: String,
                _ headers: ChargebeeContracts4.Transactions.Request.DeleteOfflineTransactionHeaders,
                _ request: ChargebeeContracts4.Transactions.Request.DeleteOfflineTransaction
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Transactions.Reply.DeleteOfflineTransaction
        }
    }
}

extension ChargebeeContracts4.Transactions: HTTP.Interface {}

extension ChargebeeContracts4.Transactions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/transactions"
        HTTP.Query.form(ChargebeeContracts4.Transactions.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts4.Transactions.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts4.Transactions.Reconcile: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/transactions"
        \.transactionId
        "reconcile"
        HTTP.Header.record(ChargebeeContracts4.Transactions.Request.ReconcileHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Transactions.Request.Reconcile.self)
    }
}

extension ChargebeeContracts4.Transactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/transactions"
        \.transactionId
        HTTP.Header.record(ChargebeeContracts4.Transactions.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts4.Transactions.Refund: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/transactions"
        \.transactionId
        "refund"
        HTTP.Header.record(ChargebeeContracts4.Transactions.Request.RefundHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Transactions.Request.Refund.self)
    }
}

extension ChargebeeContracts4.Transactions.RecordRefund: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/transactions"
        \.transactionId
        "record_refund"
        HTTP.Header.record(ChargebeeContracts4.Transactions.Request.RecordRefundHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Transactions.Request.RecordRefund.self)
    }
}

extension ChargebeeContracts4.Transactions.Void: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/transactions"
        \.transactionId
        "void"
        HTTP.Header.record(ChargebeeContracts4.Transactions.Request.VoidHeaders.self)
    }
}

extension ChargebeeContracts4.Transactions.DeleteOfflineTransaction: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/transactions"
        \.transactionId
        "delete_offline_transaction"
        HTTP.Header.record(ChargebeeContracts4.Transactions.Request.DeleteOfflineTransactionHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Transactions.Request.DeleteOfflineTransaction.self)
    }
}

extension ChargebeeContracts4.Transactions {
    public enum Request {}
}

extension ChargebeeContracts4.Transactions.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var includeDeleted: Bool?
        public var id: ChargebeeContracts4.Transactions.Request.ListQuery.Id?
        public var customerId: ChargebeeContracts4.Transactions.Request.ListQuery.CustomerId?
        public var subscriptionId: ChargebeeContracts4.Transactions.Request.ListQuery.SubscriptionId?
        public var paymentSourceId: ChargebeeContracts4.Transactions.Request.ListQuery.PaymentSourceId?
        public var paymentMethod: ChargebeeContracts4.Transactions.Request.ListQuery.PaymentMethod?
        public var gateway: ChargebeeContracts4.Transactions.Request.ListQuery.Gateway?
        public var gatewayAccountId: ChargebeeContracts4.Transactions.Request.ListQuery.GatewayAccountId?
        public var idAtGateway: ChargebeeContracts4.Transactions.Request.ListQuery.IdAtGateway?
        public var referenceNumber: ChargebeeContracts4.Transactions.Request.ListQuery.ReferenceNumber?
        public var type: ChargebeeContracts4.Transactions.Request.ListQuery.TypeValue?
        public var date: ChargebeeContracts4.Transactions.Request.ListQuery.Date?
        public var amount: ChargebeeContracts4.Transactions.Request.ListQuery.Amount?
        public var amountCapturable: ChargebeeContracts4.Transactions.Request.ListQuery.AmountCapturable?
        public var status: ChargebeeContracts4.Transactions.Request.ListQuery.Status?
        public var updatedAt: ChargebeeContracts4.Transactions.Request.ListQuery.UpdatedAt?
        public var sortBy: ChargebeeContracts4.Transactions.Request.ListQuery.SortBy?

        @inline(never)
        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            includeDeleted: Bool? = nil,
            id: ChargebeeContracts4.Transactions.Request.ListQuery.Id? = nil,
            customerId: ChargebeeContracts4.Transactions.Request.ListQuery.CustomerId? = nil,
            subscriptionId: ChargebeeContracts4.Transactions.Request.ListQuery.SubscriptionId? = nil,
            paymentSourceId: ChargebeeContracts4.Transactions.Request.ListQuery.PaymentSourceId? = nil,
            paymentMethod: ChargebeeContracts4.Transactions.Request.ListQuery.PaymentMethod? = nil,
            gateway: ChargebeeContracts4.Transactions.Request.ListQuery.Gateway? = nil,
            gatewayAccountId: ChargebeeContracts4.Transactions.Request.ListQuery.GatewayAccountId? = nil,
            idAtGateway: ChargebeeContracts4.Transactions.Request.ListQuery.IdAtGateway? = nil,
            referenceNumber: ChargebeeContracts4.Transactions.Request.ListQuery.ReferenceNumber? = nil,
            type: ChargebeeContracts4.Transactions.Request.ListQuery.TypeValue? = nil,
            date: ChargebeeContracts4.Transactions.Request.ListQuery.Date? = nil,
            amount: ChargebeeContracts4.Transactions.Request.ListQuery.Amount? = nil,
            amountCapturable: ChargebeeContracts4.Transactions.Request.ListQuery.AmountCapturable? = nil,
            status: ChargebeeContracts4.Transactions.Request.ListQuery.Status? = nil,
            updatedAt: ChargebeeContracts4.Transactions.Request.ListQuery.UpdatedAt? = nil,
            sortBy: ChargebeeContracts4.Transactions.Request.ListQuery.SortBy? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.includeDeleted = includeDeleted
            self.id = id
            self.customerId = customerId
            self.subscriptionId = subscriptionId
            self.paymentSourceId = paymentSourceId
            self.paymentMethod = paymentMethod
            self.gateway = gateway
            self.gatewayAccountId = gatewayAccountId
            self.idAtGateway = idAtGateway
            self.referenceNumber = referenceNumber
            self.type = type
            self.date = date
            self.amount = amount
            self.amountCapturable = amountCapturable
            self.status = status
            self.updatedAt = updatedAt
            self.sortBy = sortBy
        }
    }
}

extension ChargebeeContracts4.Transactions.Request {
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

extension ChargebeeContracts4.Transactions.Request {
    public struct ReconcileHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts4.Transactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Reconcile: Hashable, Sendable, Form.Coded {
        public var idAtGateway: String?
        public var customerId: String?
        public var status: ChargebeeContracts4.Transactions.Request.Reconcile.Status?

        public init(idAtGateway: String? = nil, customerId: String? = nil, status: ChargebeeContracts4.Transactions.Request.Reconcile.Status? = nil) {
            self.idAtGateway = idAtGateway
            self.customerId = customerId
            self.status = status
        }
    }
}

extension ChargebeeContracts4.Transactions.Request {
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

extension ChargebeeContracts4.Transactions.Request {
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

extension ChargebeeContracts4.Transactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Refund: Hashable, Sendable, Form.Coded {
        public var amount: Int64?
        public var comment: String?

        public init(amount: Int64? = nil, comment: String? = nil) {
            self.amount = amount
            self.comment = comment
        }
    }
}

extension ChargebeeContracts4.Transactions.Request {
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

extension ChargebeeContracts4.Transactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RecordRefund: Hashable, Sendable, Form.Coded {
        public var paymentMethod: ChargebeeContracts4.Transactions.Request.RecordRefund.PaymentMethod
        public var date: Int64
        public var amount: Int64?
        public var referenceNumber: String?
        public var customPaymentMethodId: String?
        public var comment: String?

        public init(
            paymentMethod: ChargebeeContracts4.Transactions.Request.RecordRefund.PaymentMethod,
            date: Int64,
            amount: Int64? = nil,
            referenceNumber: String? = nil,
            customPaymentMethodId: String? = nil,
            comment: String? = nil
        ) {
            self.paymentMethod = paymentMethod
            self.date = date
            self.amount = amount
            self.referenceNumber = referenceNumber
            self.customPaymentMethodId = customPaymentMethodId
            self.comment = comment
        }
    }
}

extension ChargebeeContracts4.Transactions.Request {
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

extension ChargebeeContracts4.Transactions.Request {
    public struct DeleteOfflineTransactionHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts4.Transactions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteOfflineTransaction: Hashable, Sendable, Form.Coded {
        public var comment: String?

        public init(comment: String? = nil) {
            self.comment = comment
        }
    }
}

extension ChargebeeContracts4.Transactions {
    public enum Reply {}
}

extension ChargebeeContracts4.Transactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts4.Transactions.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts4.Transactions.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts4.Transactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reconcile: Hashable, Sendable, JSON.Coded {
        public var transaction: Chargebee.Transaction

        @inline(never)
        public init(transaction: Chargebee.Transaction) {
            self.transaction = transaction
        }
    }
}

extension ChargebeeContracts4.Transactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var transaction: Chargebee.Transaction

        @inline(never)
        public init(transaction: Chargebee.Transaction) {
            self.transaction = transaction
        }
    }
}

extension ChargebeeContracts4.Transactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refund: Hashable, Sendable, JSON.Coded {
        public var transaction: Chargebee.Transaction

        @inline(never)
        public init(transaction: Chargebee.Transaction) {
            self.transaction = transaction
        }
    }
}

extension ChargebeeContracts4.Transactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecordRefund: Hashable, Sendable, JSON.Coded {
        public var transaction: Chargebee.Transaction

        @inline(never)
        public init(transaction: Chargebee.Transaction) {
            self.transaction = transaction
        }
    }
}

extension ChargebeeContracts4.Transactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Void: Hashable, Sendable, JSON.Coded {
        public var transaction: Chargebee.Transaction

        @inline(never)
        public init(transaction: Chargebee.Transaction) {
            self.transaction = transaction
        }
    }
}

extension ChargebeeContracts4.Transactions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteOfflineTransaction: Hashable, Sendable, JSON.Coded {
        public var transaction: Chargebee.Transaction

        @inline(never)
        public init(transaction: Chargebee.Transaction) {
            self.transaction = transaction
        }
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.CustomerId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.CustomerId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.SubscriptionId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.SubscriptionId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.PaymentSourceId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.PaymentSourceId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.PaymentMethod.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.PaymentMethod.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.PaymentMethod.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.PaymentMethod.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.PaymentMethod {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case cash
        case check
        case chargeback
        case bankTransfer = "bank_transfer"
        case amazonPayments = "amazon_payments"
        case paypalExpressCheckout = "paypal_express_checkout"
        case directDebit = "direct_debit"
        case alipay
        case unionpay
        case applePay = "apple_pay"
        case wechatPay = "wechat_pay"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case ideal
        case googlePay = "google_pay"
        case sofort
        case bancontact
        case giropay
        case dotpay
        case other
        case upi
        case netbankingEmandates = "netbanking_emandates"
        case custom
        case boleto
        case venmo
        case payTo = "pay_to"
        case fasterPayments = "faster_payments"
        case sepaInstantTransfer = "sepa_instant_transfer"
        case automatedBankTransfer = "automated_bank_transfer"
        case klarnaPayNow = "klarna_pay_now"
        case onlineBankingPoland = "online_banking_poland"
        case payconiqByBancontact = "payconiq_by_bancontact"
        case electronicPaymentStandard = "electronic_payment_standard"
        case kbcPaymentButton = "kbc_payment_button"
        case payByBank = "pay_by_bank"
        case trustly
        case stablecoin
        case kakaoPay = "kakao_pay"
        case naverPay = "naver_pay"
        case revolutPay = "revolut_pay"
        case cashAppPay = "cash_app_pay"
        case pix
        case twint
        case goPay = "go_pay"
        case grabPay = "grab_pay"
        case payCo = "pay_co"
        case afterPay = "after_pay"
        case swish
        case payme
        case klarna
        case alipayHk = "alipay_hk"
        case paypay
        case gcash
        case southKoreanCards = "south_korean_cards"
        case paynow
        case bizum
        case promptpay
        case dana
        case touchNGo = "touch_n_go"
        case tamara
        case qpay
        case ovo
        case momo
        case mercadoPago = "mercado_pago"
        case nequi
        case nupay
        case picpay
        case thaiQr = "thai_qr"
        case blik
        case fpx
        case wero
        case p24
        case affirmPay = "affirm_pay"
        case rakutenPay = "rakuten_pay"
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.PaymentMethod {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case cash
        case check
        case chargeback
        case bankTransfer = "bank_transfer"
        case amazonPayments = "amazon_payments"
        case paypalExpressCheckout = "paypal_express_checkout"
        case directDebit = "direct_debit"
        case alipay
        case unionpay
        case applePay = "apple_pay"
        case wechatPay = "wechat_pay"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case ideal
        case googlePay = "google_pay"
        case sofort
        case bancontact
        case giropay
        case dotpay
        case other
        case upi
        case netbankingEmandates = "netbanking_emandates"
        case custom
        case boleto
        case venmo
        case payTo = "pay_to"
        case fasterPayments = "faster_payments"
        case sepaInstantTransfer = "sepa_instant_transfer"
        case automatedBankTransfer = "automated_bank_transfer"
        case klarnaPayNow = "klarna_pay_now"
        case onlineBankingPoland = "online_banking_poland"
        case payconiqByBancontact = "payconiq_by_bancontact"
        case electronicPaymentStandard = "electronic_payment_standard"
        case kbcPaymentButton = "kbc_payment_button"
        case payByBank = "pay_by_bank"
        case trustly
        case stablecoin
        case kakaoPay = "kakao_pay"
        case naverPay = "naver_pay"
        case revolutPay = "revolut_pay"
        case cashAppPay = "cash_app_pay"
        case pix
        case twint
        case goPay = "go_pay"
        case grabPay = "grab_pay"
        case payCo = "pay_co"
        case afterPay = "after_pay"
        case swish
        case payme
        case klarna
        case alipayHk = "alipay_hk"
        case paypay
        case gcash
        case southKoreanCards = "south_korean_cards"
        case paynow
        case bizum
        case promptpay
        case dana
        case touchNGo = "touch_n_go"
        case tamara
        case qpay
        case ovo
        case momo
        case mercadoPago = "mercado_pago"
        case nequi
        case nupay
        case picpay
        case thaiQr = "thai_qr"
        case blik
        case fpx
        case wero
        case p24
        case affirmPay = "affirm_pay"
        case rakutenPay = "rakuten_pay"
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.PaymentMethod {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case cash
        case check
        case chargeback
        case bankTransfer = "bank_transfer"
        case amazonPayments = "amazon_payments"
        case paypalExpressCheckout = "paypal_express_checkout"
        case directDebit = "direct_debit"
        case alipay
        case unionpay
        case applePay = "apple_pay"
        case wechatPay = "wechat_pay"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case ideal
        case googlePay = "google_pay"
        case sofort
        case bancontact
        case giropay
        case dotpay
        case other
        case upi
        case netbankingEmandates = "netbanking_emandates"
        case custom
        case boleto
        case venmo
        case payTo = "pay_to"
        case fasterPayments = "faster_payments"
        case sepaInstantTransfer = "sepa_instant_transfer"
        case automatedBankTransfer = "automated_bank_transfer"
        case klarnaPayNow = "klarna_pay_now"
        case onlineBankingPoland = "online_banking_poland"
        case payconiqByBancontact = "payconiq_by_bancontact"
        case electronicPaymentStandard = "electronic_payment_standard"
        case kbcPaymentButton = "kbc_payment_button"
        case payByBank = "pay_by_bank"
        case trustly
        case stablecoin
        case kakaoPay = "kakao_pay"
        case naverPay = "naver_pay"
        case revolutPay = "revolut_pay"
        case cashAppPay = "cash_app_pay"
        case pix
        case twint
        case goPay = "go_pay"
        case grabPay = "grab_pay"
        case payCo = "pay_co"
        case afterPay = "after_pay"
        case swish
        case payme
        case klarna
        case alipayHk = "alipay_hk"
        case paypay
        case gcash
        case southKoreanCards = "south_korean_cards"
        case paynow
        case bizum
        case promptpay
        case dana
        case touchNGo = "touch_n_go"
        case tamara
        case qpay
        case ovo
        case momo
        case mercadoPago = "mercado_pago"
        case nequi
        case nupay
        case picpay
        case thaiQr = "thai_qr"
        case blik
        case fpx
        case wero
        case p24
        case affirmPay = "affirm_pay"
        case rakutenPay = "rakuten_pay"
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.PaymentMethod {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case card
        case cash
        case check
        case chargeback
        case bankTransfer = "bank_transfer"
        case amazonPayments = "amazon_payments"
        case paypalExpressCheckout = "paypal_express_checkout"
        case directDebit = "direct_debit"
        case alipay
        case unionpay
        case applePay = "apple_pay"
        case wechatPay = "wechat_pay"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case ideal
        case googlePay = "google_pay"
        case sofort
        case bancontact
        case giropay
        case dotpay
        case other
        case upi
        case netbankingEmandates = "netbanking_emandates"
        case custom
        case boleto
        case venmo
        case payTo = "pay_to"
        case fasterPayments = "faster_payments"
        case sepaInstantTransfer = "sepa_instant_transfer"
        case automatedBankTransfer = "automated_bank_transfer"
        case klarnaPayNow = "klarna_pay_now"
        case onlineBankingPoland = "online_banking_poland"
        case payconiqByBancontact = "payconiq_by_bancontact"
        case electronicPaymentStandard = "electronic_payment_standard"
        case kbcPaymentButton = "kbc_payment_button"
        case payByBank = "pay_by_bank"
        case trustly
        case stablecoin
        case kakaoPay = "kakao_pay"
        case naverPay = "naver_pay"
        case revolutPay = "revolut_pay"
        case cashAppPay = "cash_app_pay"
        case pix
        case twint
        case goPay = "go_pay"
        case grabPay = "grab_pay"
        case payCo = "pay_co"
        case afterPay = "after_pay"
        case swish
        case payme
        case klarna
        case alipayHk = "alipay_hk"
        case paypay
        case gcash
        case southKoreanCards = "south_korean_cards"
        case paynow
        case bizum
        case promptpay
        case dana
        case touchNGo = "touch_n_go"
        case tamara
        case qpay
        case ovo
        case momo
        case mercadoPago = "mercado_pago"
        case nequi
        case nupay
        case picpay
        case thaiQr = "thai_qr"
        case blik
        case fpx
        case wero
        case p24
        case affirmPay = "affirm_pay"
        case rakutenPay = "rakuten_pay"
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.Gateway.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.Gateway.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.Gateway.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.Gateway.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.Gateway {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargebee
        case chargebeePayments = "chargebee_payments"
        case adyen
        case stripe
        case wepay
        case braintree
        case authorizeNet = "authorize_net"
        case paypalPro = "paypal_pro"
        case pin
        case eway
        case ewayRapid = "eway_rapid"
        case worldpay
        case balancedPayments = "balanced_payments"
        case beanstream
        case bluepay
        case elavon
        case firstDataGlobal = "first_data_global"
        case hdfc
        case migs
        case nmi
        case ogone
        case paymill
        case paypalPayflowPro = "paypal_payflow_pro"
        case sagePay = "sage_pay"
        case tco
        case wirecard
        case amazonPayments = "amazon_payments"
        case paypalExpressCheckout = "paypal_express_checkout"
        case gocardless
        case orbital
        case monerisUs = "moneris_us"
        case moneris
        case bluesnap
        case cybersource
        case vantiv
        case checkoutCom = "checkout_com"
        case paypal
        case ingenicoDirect = "ingenico_direct"
        case exact
        case mollie
        case quickbooks
        case razorpay
        case globalPayments = "global_payments"
        case bankOfAmerica = "bank_of_america"
        case ecentric
        case metricsGlobal = "metrics_global"
        case windcave
        case payCom = "pay_com"
        case ebanx
        case dlocal
        case nuvei
        case solidgate
        case paystack
        case jpMorgan = "jp_morgan"
        case deutscheBank = "deutsche_bank"
        case ezidebit
        case twikey
        case tempus
        case moyasar
        case payway
        case payu
        case notApplicable = "not_applicable"
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.Gateway {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargebee
        case chargebeePayments = "chargebee_payments"
        case adyen
        case stripe
        case wepay
        case braintree
        case authorizeNet = "authorize_net"
        case paypalPro = "paypal_pro"
        case pin
        case eway
        case ewayRapid = "eway_rapid"
        case worldpay
        case balancedPayments = "balanced_payments"
        case beanstream
        case bluepay
        case elavon
        case firstDataGlobal = "first_data_global"
        case hdfc
        case migs
        case nmi
        case ogone
        case paymill
        case paypalPayflowPro = "paypal_payflow_pro"
        case sagePay = "sage_pay"
        case tco
        case wirecard
        case amazonPayments = "amazon_payments"
        case paypalExpressCheckout = "paypal_express_checkout"
        case gocardless
        case orbital
        case monerisUs = "moneris_us"
        case moneris
        case bluesnap
        case cybersource
        case vantiv
        case checkoutCom = "checkout_com"
        case paypal
        case ingenicoDirect = "ingenico_direct"
        case exact
        case mollie
        case quickbooks
        case razorpay
        case globalPayments = "global_payments"
        case bankOfAmerica = "bank_of_america"
        case ecentric
        case metricsGlobal = "metrics_global"
        case windcave
        case payCom = "pay_com"
        case ebanx
        case dlocal
        case nuvei
        case solidgate
        case paystack
        case jpMorgan = "jp_morgan"
        case deutscheBank = "deutsche_bank"
        case ezidebit
        case twikey
        case tempus
        case moyasar
        case payway
        case payu
        case notApplicable = "not_applicable"
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.Gateway {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargebee
        case chargebeePayments = "chargebee_payments"
        case adyen
        case stripe
        case wepay
        case braintree
        case authorizeNet = "authorize_net"
        case paypalPro = "paypal_pro"
        case pin
        case eway
        case ewayRapid = "eway_rapid"
        case worldpay
        case balancedPayments = "balanced_payments"
        case beanstream
        case bluepay
        case elavon
        case firstDataGlobal = "first_data_global"
        case hdfc
        case migs
        case nmi
        case ogone
        case paymill
        case paypalPayflowPro = "paypal_payflow_pro"
        case sagePay = "sage_pay"
        case tco
        case wirecard
        case amazonPayments = "amazon_payments"
        case paypalExpressCheckout = "paypal_express_checkout"
        case gocardless
        case orbital
        case monerisUs = "moneris_us"
        case moneris
        case bluesnap
        case cybersource
        case vantiv
        case checkoutCom = "checkout_com"
        case paypal
        case ingenicoDirect = "ingenico_direct"
        case exact
        case mollie
        case quickbooks
        case razorpay
        case globalPayments = "global_payments"
        case bankOfAmerica = "bank_of_america"
        case ecentric
        case metricsGlobal = "metrics_global"
        case windcave
        case payCom = "pay_com"
        case ebanx
        case dlocal
        case nuvei
        case solidgate
        case paystack
        case jpMorgan = "jp_morgan"
        case deutscheBank = "deutsche_bank"
        case ezidebit
        case twikey
        case tempus
        case moyasar
        case payway
        case payu
        case notApplicable = "not_applicable"
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.Gateway {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargebee
        case chargebeePayments = "chargebee_payments"
        case adyen
        case stripe
        case wepay
        case braintree
        case authorizeNet = "authorize_net"
        case paypalPro = "paypal_pro"
        case pin
        case eway
        case ewayRapid = "eway_rapid"
        case worldpay
        case balancedPayments = "balanced_payments"
        case beanstream
        case bluepay
        case elavon
        case firstDataGlobal = "first_data_global"
        case hdfc
        case migs
        case nmi
        case ogone
        case paymill
        case paypalPayflowPro = "paypal_payflow_pro"
        case sagePay = "sage_pay"
        case tco
        case wirecard
        case amazonPayments = "amazon_payments"
        case paypalExpressCheckout = "paypal_express_checkout"
        case gocardless
        case orbital
        case monerisUs = "moneris_us"
        case moneris
        case bluesnap
        case cybersource
        case vantiv
        case checkoutCom = "checkout_com"
        case paypal
        case ingenicoDirect = "ingenico_direct"
        case exact
        case mollie
        case quickbooks
        case razorpay
        case globalPayments = "global_payments"
        case bankOfAmerica = "bank_of_america"
        case ecentric
        case metricsGlobal = "metrics_global"
        case windcave
        case payCom = "pay_com"
        case ebanx
        case dlocal
        case nuvei
        case solidgate
        case paystack
        case jpMorgan = "jp_morgan"
        case deutscheBank = "deutsche_bank"
        case ezidebit
        case twikey
        case tempus
        case moyasar
        case payway
        case payu
        case notApplicable = "not_applicable"
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.ReferenceNumber.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.ReferenceNumber {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.TypeValue.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.TypeValue.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.TypeValue.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.TypeValue.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.TypeValue {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authorization
        case payment
        case refund
        case paymentReversal = "payment_reversal"
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.TypeValue {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authorization
        case payment
        case refund
        case paymentReversal = "payment_reversal"
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.TypeValue {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authorization
        case payment
        case refund
        case paymentReversal = "payment_reversal"
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.TypeValue {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authorization
        case payment
        case refund
        case paymentReversal = "payment_reversal"
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case success
        case voided
        case failure
        case timeout
        case needsAttention = "needs_attention"
        case lateFailure = "late_failure"
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case success
        case voided
        case failure
        case timeout
        case needsAttention = "needs_attention"
        case lateFailure = "late_failure"
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case success
        case voided
        case failure
        case timeout
        case needsAttention = "needs_attention"
        case lateFailure = "late_failure"
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case success
        case voided
        case failure
        case timeout
        case needsAttention = "needs_attention"
        case lateFailure = "late_failure"
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.SortBy.Asc {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.SortBy.Desc {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.SortBy {
    public enum Asc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case date
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery.SortBy {
    public enum Desc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case date
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery {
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

extension ChargebeeContracts4.Transactions.Request.ListQuery {
    @Form(keys: .snake)
    public struct CustomerId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts4.Transactions.Request.ListQuery.CustomerId.IsPresent?
        public var `in`: String?
        public var notIn: String?

        public init(
            is: String? = nil,
            isNot: String? = nil,
            startsWith: String? = nil,
            isPresent: ChargebeeContracts4.Transactions.Request.ListQuery.CustomerId.IsPresent? = nil,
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

extension ChargebeeContracts4.Transactions.Request.ListQuery {
    @Form(keys: .snake)
    public struct SubscriptionId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts4.Transactions.Request.ListQuery.SubscriptionId.IsPresent?
        public var `in`: String?
        public var notIn: String?

        public init(
            is: String? = nil,
            isNot: String? = nil,
            startsWith: String? = nil,
            isPresent: ChargebeeContracts4.Transactions.Request.ListQuery.SubscriptionId.IsPresent? = nil,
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

extension ChargebeeContracts4.Transactions.Request.ListQuery {
    @Form(keys: .snake)
    public struct PaymentSourceId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts4.Transactions.Request.ListQuery.PaymentSourceId.IsPresent?
        public var `in`: String?
        public var notIn: String?

        public init(
            is: String? = nil,
            isNot: String? = nil,
            startsWith: String? = nil,
            isPresent: ChargebeeContracts4.Transactions.Request.ListQuery.PaymentSourceId.IsPresent? = nil,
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

extension ChargebeeContracts4.Transactions.Request.ListQuery {
    @Form(keys: .snake)
    public struct PaymentMethod: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts4.Transactions.Request.ListQuery.PaymentMethod.Is?
        public var isNot: ChargebeeContracts4.Transactions.Request.ListQuery.PaymentMethod.IsNot?
        public var `in`: ChargebeeContracts4.Transactions.Request.ListQuery.PaymentMethod.In?
        public var notIn: ChargebeeContracts4.Transactions.Request.ListQuery.PaymentMethod.NotIn?

        public init(
            is: ChargebeeContracts4.Transactions.Request.ListQuery.PaymentMethod.Is? = nil,
            isNot: ChargebeeContracts4.Transactions.Request.ListQuery.PaymentMethod.IsNot? = nil,
            in: ChargebeeContracts4.Transactions.Request.ListQuery.PaymentMethod.In? = nil,
            notIn: ChargebeeContracts4.Transactions.Request.ListQuery.PaymentMethod.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery {
    @Form(keys: .snake)
    public struct Gateway: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts4.Transactions.Request.ListQuery.Gateway.Is?
        public var isNot: ChargebeeContracts4.Transactions.Request.ListQuery.Gateway.IsNot?
        public var `in`: ChargebeeContracts4.Transactions.Request.ListQuery.Gateway.In?
        public var notIn: ChargebeeContracts4.Transactions.Request.ListQuery.Gateway.NotIn?

        public init(
            is: ChargebeeContracts4.Transactions.Request.ListQuery.Gateway.Is? = nil,
            isNot: ChargebeeContracts4.Transactions.Request.ListQuery.Gateway.IsNot? = nil,
            in: ChargebeeContracts4.Transactions.Request.ListQuery.Gateway.In? = nil,
            notIn: ChargebeeContracts4.Transactions.Request.ListQuery.Gateway.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery {
    @Form(keys: .snake)
    public struct GatewayAccountId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts4.Transactions.Request.ListQuery {
    @Form(keys: .snake)
    public struct IdAtGateway: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts4.Transactions.Request.ListQuery {
    @Form(keys: .snake)
    public struct ReferenceNumber: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts4.Transactions.Request.ListQuery.ReferenceNumber.IsPresent?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, isPresent: ChargebeeContracts4.Transactions.Request.ListQuery.ReferenceNumber.IsPresent? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery {
    @Form(keys: .snake)
    public struct TypeValue: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts4.Transactions.Request.ListQuery.TypeValue.Is?
        public var isNot: ChargebeeContracts4.Transactions.Request.ListQuery.TypeValue.IsNot?
        public var `in`: ChargebeeContracts4.Transactions.Request.ListQuery.TypeValue.In?
        public var notIn: ChargebeeContracts4.Transactions.Request.ListQuery.TypeValue.NotIn?

        public init(
            is: ChargebeeContracts4.Transactions.Request.ListQuery.TypeValue.Is? = nil,
            isNot: ChargebeeContracts4.Transactions.Request.ListQuery.TypeValue.IsNot? = nil,
            in: ChargebeeContracts4.Transactions.Request.ListQuery.TypeValue.In? = nil,
            notIn: ChargebeeContracts4.Transactions.Request.ListQuery.TypeValue.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery {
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

extension ChargebeeContracts4.Transactions.Request.ListQuery {
    @Form(keys: .snake)
    public struct Amount: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts4.Transactions.Request.ListQuery {
    @Form(keys: .snake)
    public struct AmountCapturable: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts4.Transactions.Request.ListQuery {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts4.Transactions.Request.ListQuery.Status.Is?
        public var isNot: ChargebeeContracts4.Transactions.Request.ListQuery.Status.IsNot?
        public var `in`: ChargebeeContracts4.Transactions.Request.ListQuery.Status.In?
        public var notIn: ChargebeeContracts4.Transactions.Request.ListQuery.Status.NotIn?

        public init(
            is: ChargebeeContracts4.Transactions.Request.ListQuery.Status.Is? = nil,
            isNot: ChargebeeContracts4.Transactions.Request.ListQuery.Status.IsNot? = nil,
            in: ChargebeeContracts4.Transactions.Request.ListQuery.Status.In? = nil,
            notIn: ChargebeeContracts4.Transactions.Request.ListQuery.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts4.Transactions.Request.ListQuery {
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

extension ChargebeeContracts4.Transactions.Request.ListQuery {
    @Form(keys: .snake)
    public struct SortBy: Hashable, Sendable, Form.Coded {
        public var asc: ChargebeeContracts4.Transactions.Request.ListQuery.SortBy.Asc?
        public var desc: ChargebeeContracts4.Transactions.Request.ListQuery.SortBy.Desc?
        @Remaining
        public var additional: [String: String]

        public init(
            asc: ChargebeeContracts4.Transactions.Request.ListQuery.SortBy.Asc? = nil,
            desc: ChargebeeContracts4.Transactions.Request.ListQuery.SortBy.Desc? = nil,
            additional: [String: String] = [:]
        ) {
            self.asc = asc
            self.desc = desc
            self.additional = additional
        }
    }
}

extension ChargebeeContracts4.Transactions.Request.ListHeaders {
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

extension ChargebeeContracts4.Transactions.Request.ListHeaders {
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

extension ChargebeeContracts4.Transactions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var transaction: Chargebee.Transaction

        @inline(never)
        public init(transaction: Chargebee.Transaction) {
            self.transaction = transaction
        }
    }
}

extension ChargebeeContracts4.Transactions.Request.ReconcileHeaders {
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

extension ChargebeeContracts4.Transactions.Request.ReconcileHeaders {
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

extension ChargebeeContracts4.Transactions.Request.Reconcile.Status {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.Reconcile {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case success
        case failure
    }
}

extension ChargebeeContracts4.Transactions.Request.GetHeaders {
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

extension ChargebeeContracts4.Transactions.Request.GetHeaders {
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

extension ChargebeeContracts4.Transactions.Request.RefundHeaders {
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

extension ChargebeeContracts4.Transactions.Request.RefundHeaders {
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

extension ChargebeeContracts4.Transactions.Request.RecordRefundHeaders {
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

extension ChargebeeContracts4.Transactions.Request.RecordRefundHeaders {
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

extension ChargebeeContracts4.Transactions.Request.RecordRefund.PaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Transactions.Request.RecordRefund {
    public enum PaymentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cash
        case check
        case chargeback
        case bankTransfer = "bank_transfer"
        case other
        case custom
    }
}

extension ChargebeeContracts4.Transactions.Request.VoidHeaders {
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

extension ChargebeeContracts4.Transactions.Request.VoidHeaders {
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

extension ChargebeeContracts4.Transactions.Request.DeleteOfflineTransactionHeaders {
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

extension ChargebeeContracts4.Transactions.Request.DeleteOfflineTransactionHeaders {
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
