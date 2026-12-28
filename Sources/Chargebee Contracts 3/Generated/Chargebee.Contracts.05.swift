public import Chargebee_Types
public import Chargebee_Types_1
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

extension ChargebeeContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GatewayRequestLogs: GatewayRequestLogs.Interface, Sendable {
        public protocol Interface {
            func get(
                gatewayRequestLogLogId: String,
                _ headers: ChargebeeContracts3.GatewayRequestLogs.Request.GetHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.GatewayRequestLogs.Reply.Get
            func list(
                _ query: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery,
                _ headers: ChargebeeContracts3.GatewayRequestLogs.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts3.GatewayRequestLogs.Reply.List
        }
    }
}

extension ChargebeeContracts3.GatewayRequestLogs: HTTP.Interface {}

extension ChargebeeContracts3.GatewayRequestLogs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/gateway_request_logs"
        \.gatewayRequestLogLogId
        HTTP.Header.record(ChargebeeContracts3.GatewayRequestLogs.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts3.GatewayRequestLogs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/gateway_request_logs"
        HTTP.Query.form(ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts3.GatewayRequestLogs.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts3.GatewayRequestLogs {
    public enum Request {}
}

extension ChargebeeContracts3.GatewayRequestLogs.Request {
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

extension ChargebeeContracts3.GatewayRequestLogs.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var logId: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.LogId?
        public var gateway: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.Gateway?
        public var statusCode: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.StatusCode?
        public var method: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.Method?
        public var url: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.Url?
        public var customerHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.CustomerHandle?
        public var invoiceHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.InvoiceHandle?
        public var transactionHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.TransactionHandle?
        public var paymentMethodHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.PaymentMethodHandle?
        public var gatewayCredentialHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.GatewayCredentialHandle?
        public var paymentAttemptHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.PaymentAttemptHandle?
        public var paymentIntentHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.PaymentIntentHandle?
        public var operationName: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.OperationName?
        public var operationType: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.OperationType?
        public var source: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.Source?
        public var invocationTime: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.InvocationTime?
        public var responseReceivedAt: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.ResponseReceivedAt?
        public var sortBy: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.SortBy?

        @inline(never)
        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            logId: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.LogId? = nil,
            gateway: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.Gateway? = nil,
            statusCode: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.StatusCode? = nil,
            method: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.Method? = nil,
            url: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.Url? = nil,
            customerHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.CustomerHandle? = nil,
            invoiceHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.InvoiceHandle? = nil,
            transactionHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.TransactionHandle? = nil,
            paymentMethodHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.PaymentMethodHandle? = nil,
            gatewayCredentialHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.GatewayCredentialHandle? = nil,
            paymentAttemptHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.PaymentAttemptHandle? = nil,
            paymentIntentHandle: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.PaymentIntentHandle? = nil,
            operationName: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.OperationName? = nil,
            operationType: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.OperationType? = nil,
            source: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.Source? = nil,
            invocationTime: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.InvocationTime? = nil,
            responseReceivedAt: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.ResponseReceivedAt? = nil,
            sortBy: ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery.SortBy? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.logId = logId
            self.gateway = gateway
            self.statusCode = statusCode
            self.method = method
            self.url = url
            self.customerHandle = customerHandle
            self.invoiceHandle = invoiceHandle
            self.transactionHandle = transactionHandle
            self.paymentMethodHandle = paymentMethodHandle
            self.gatewayCredentialHandle = gatewayCredentialHandle
            self.paymentAttemptHandle = paymentAttemptHandle
            self.paymentIntentHandle = paymentIntentHandle
            self.operationName = operationName
            self.operationType = operationType
            self.source = source
            self.invocationTime = invocationTime
            self.responseReceivedAt = responseReceivedAt
            self.sortBy = sortBy
        }
    }
}

extension ChargebeeContracts3.GatewayRequestLogs.Request {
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

extension ChargebeeContracts3.GatewayRequestLogs {
    public enum Reply {}
}

extension ChargebeeContracts3.GatewayRequestLogs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var gatewayRequestLog: Chargebee.GatewayRequestLog

        public init(gatewayRequestLog: Chargebee.GatewayRequestLog) {
            self.gatewayRequestLog = gatewayRequestLog
        }
    }
}

extension ChargebeeContracts3.GatewayRequestLogs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts3.GatewayRequestLogs.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts3.GatewayRequestLogs.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts3.GatewayRequestLogs.Request.GetHeaders {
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

extension ChargebeeContracts3.GatewayRequestLogs.Request.GetHeaders {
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

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery {
    @Form(keys: .snake)
    public struct LogId: Hashable, Sendable, Form.Coded {
        public var notIn: String?
        public var `in`: String?
        public var isNot: String?
        public var `is`: String?

        public init(notIn: String? = nil, in: String? = nil, isNot: String? = nil, is: String? = nil) {
            self.notIn = notIn
            self.`in` = `in`
            self.isNot = isNot
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery {
    @Form(keys: .snake)
    public struct Gateway: Hashable, Sendable, Form.Coded {
        public var notIn: String?
        public var `in`: String?
        public var isNot: String?
        public var `is`: String?

        public init(notIn: String? = nil, in: String? = nil, isNot: String? = nil, is: String? = nil) {
            self.notIn = notIn
            self.`in` = `in`
            self.isNot = isNot
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery {
    @Form(keys: .snake)
    public struct StatusCode: Hashable, Sendable, Form.Coded {
        public var notIn: String?
        public var `in`: String?
        public var isNot: String?
        public var `is`: String?

        public init(notIn: String? = nil, in: String? = nil, isNot: String? = nil, is: String? = nil) {
            self.notIn = notIn
            self.`in` = `in`
            self.isNot = isNot
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery {
    @Form(keys: .snake)
    public struct Method: Hashable, Sendable, Form.Coded {
        public var notIn: String?
        public var `in`: String?
        public var isNot: String?
        public var `is`: String?

        public init(notIn: String? = nil, in: String? = nil, isNot: String? = nil, is: String? = nil) {
            self.notIn = notIn
            self.`in` = `in`
            self.isNot = isNot
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery {
    @Form(keys: .snake)
    public struct Url: Hashable, Sendable, Form.Coded {
        public var notIn: String?
        public var `in`: String?
        public var isNot: String?
        public var `is`: String?

        public init(notIn: String? = nil, in: String? = nil, isNot: String? = nil, is: String? = nil) {
            self.notIn = notIn
            self.`in` = `in`
            self.isNot = isNot
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery {
    @Form(keys: .snake)
    public struct CustomerHandle: Hashable, Sendable, Form.Coded {
        public var notIn: String?
        public var `in`: String?
        public var isNot: String?
        public var `is`: String?

        public init(notIn: String? = nil, in: String? = nil, isNot: String? = nil, is: String? = nil) {
            self.notIn = notIn
            self.`in` = `in`
            self.isNot = isNot
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery {
    @Form(keys: .snake)
    public struct InvoiceHandle: Hashable, Sendable, Form.Coded {
        public var notIn: String?
        public var `in`: String?
        public var isNot: String?
        public var `is`: String?

        public init(notIn: String? = nil, in: String? = nil, isNot: String? = nil, is: String? = nil) {
            self.notIn = notIn
            self.`in` = `in`
            self.isNot = isNot
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery {
    @Form(keys: .snake)
    public struct TransactionHandle: Hashable, Sendable, Form.Coded {
        public var notIn: String?
        public var `in`: String?
        public var isNot: String?
        public var `is`: String?

        public init(notIn: String? = nil, in: String? = nil, isNot: String? = nil, is: String? = nil) {
            self.notIn = notIn
            self.`in` = `in`
            self.isNot = isNot
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery {
    @Form(keys: .snake)
    public struct PaymentMethodHandle: Hashable, Sendable, Form.Coded {
        public var notIn: String?
        public var `in`: String?
        public var isNot: String?
        public var `is`: String?

        public init(notIn: String? = nil, in: String? = nil, isNot: String? = nil, is: String? = nil) {
            self.notIn = notIn
            self.`in` = `in`
            self.isNot = isNot
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery {
    @Form(keys: .snake)
    public struct GatewayCredentialHandle: Hashable, Sendable, Form.Coded {
        public var notIn: String?
        public var `in`: String?
        public var isNot: String?
        public var `is`: String?

        public init(notIn: String? = nil, in: String? = nil, isNot: String? = nil, is: String? = nil) {
            self.notIn = notIn
            self.`in` = `in`
            self.isNot = isNot
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery {
    @Form(keys: .snake)
    public struct PaymentAttemptHandle: Hashable, Sendable, Form.Coded {
        public var notIn: String?
        public var `in`: String?
        public var isNot: String?
        public var `is`: String?

        public init(notIn: String? = nil, in: String? = nil, isNot: String? = nil, is: String? = nil) {
            self.notIn = notIn
            self.`in` = `in`
            self.isNot = isNot
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery {
    @Form(keys: .snake)
    public struct PaymentIntentHandle: Hashable, Sendable, Form.Coded {
        public var notIn: String?
        public var `in`: String?
        public var isNot: String?
        public var `is`: String?

        public init(notIn: String? = nil, in: String? = nil, isNot: String? = nil, is: String? = nil) {
            self.notIn = notIn
            self.`in` = `in`
            self.isNot = isNot
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery {
    @Form(keys: .snake)
    public struct OperationName: Hashable, Sendable, Form.Coded {
        public var notIn: String?
        public var `in`: String?
        public var isNot: String?
        public var `is`: String?

        public init(notIn: String? = nil, in: String? = nil, isNot: String? = nil, is: String? = nil) {
            self.notIn = notIn
            self.`in` = `in`
            self.isNot = isNot
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery {
    @Form(keys: .snake)
    public struct OperationType: Hashable, Sendable, Form.Coded {
        public var notIn: String?
        public var `in`: String?
        public var isNot: String?
        public var `is`: String?

        public init(notIn: String? = nil, in: String? = nil, isNot: String? = nil, is: String? = nil) {
            self.notIn = notIn
            self.`in` = `in`
            self.isNot = isNot
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery {
    @Form(keys: .snake)
    public struct Source: Hashable, Sendable, Form.Coded {
        public var notIn: String?
        public var `in`: String?
        public var isNot: String?
        public var `is`: String?

        public init(notIn: String? = nil, in: String? = nil, isNot: String? = nil, is: String? = nil) {
            self.notIn = notIn
            self.`in` = `in`
            self.isNot = isNot
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery {
    @Form(keys: .snake)
    public struct InvocationTime: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery {
    @Form(keys: .snake)
    public struct ResponseReceivedAt: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListQuery {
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

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListHeaders {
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

extension ChargebeeContracts3.GatewayRequestLogs.Request.ListHeaders {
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

extension ChargebeeContracts3.GatewayRequestLogs.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var gatewayRequestLog: Chargebee.GatewayRequestLog

        public init(gatewayRequestLog: Chargebee.GatewayRequestLog) {
            self.gatewayRequestLog = gatewayRequestLog
        }
    }
}
