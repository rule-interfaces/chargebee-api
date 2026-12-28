public import Chargebee_Types
public import Chargebee_Types_1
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

extension ChargebeeContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InvoiceRetryContexts: InvoiceRetryContexts.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery,
                _ headers: ChargebeeContracts7.InvoiceRetryContexts.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.InvoiceRetryContexts.Reply.List
        }
    }
}

extension ChargebeeContracts7.InvoiceRetryContexts: HTTP.Interface {}

extension ChargebeeContracts7.InvoiceRetryContexts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/invoice_retry_contexts"
        HTTP.Query.form(ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts7.InvoiceRetryContexts.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts7.InvoiceRetryContexts {
    public enum Request {}
}

extension ChargebeeContracts7.InvoiceRetryContexts.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var invoiceId: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.InvoiceId?
        public var retrySegmentId: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.RetrySegmentId?
        public var invoice: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice?

        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            invoiceId: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.InvoiceId? = nil,
            retrySegmentId: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.RetrySegmentId? = nil,
            invoice: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.invoiceId = invoiceId
            self.retrySegmentId = retrySegmentId
            self.invoice = invoice
        }
    }
}

extension ChargebeeContracts7.InvoiceRetryContexts.Request {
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

extension ChargebeeContracts7.InvoiceRetryContexts {
    public enum Reply {}
}

extension ChargebeeContracts7.InvoiceRetryContexts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts7.InvoiceRetryContexts.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts7.InvoiceRetryContexts.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice.DunningStatus.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice.DunningStatus.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice.DunningStatus.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice.DunningStatus.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice.DunningStatus {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case exhausted
        case stopped
        case success
    }
}

extension ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice.DunningStatus {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case exhausted
        case stopped
        case success
    }
}

extension ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice.DunningStatus {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case exhausted
        case stopped
        case success
    }
}

extension ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice.DunningStatus {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
        case exhausted
        case stopped
        case success
    }
}

extension ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice {
    @Form(keys: .snake)
    public struct DunningStatus: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice.DunningStatus.Is?
        public var isNot: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice.DunningStatus.IsNot?
        public var `in`: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice.DunningStatus.In?
        public var notIn: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice.DunningStatus.NotIn?

        public init(
            is: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice.DunningStatus.Is? = nil,
            isNot: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice.DunningStatus.IsNot? = nil,
            in: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice.DunningStatus.In? = nil,
            notIn: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice.DunningStatus.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery {
    @Form(keys: .snake)
    public struct InvoiceId: Hashable, Sendable, Form.Coded {
        public var `is`: String?

        public init(is: String? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery {
    @Form(keys: .snake)
    public struct RetrySegmentId: Hashable, Sendable, Form.Coded {
        public var `is`: String?

        public init(is: String? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery {
    @Form(keys: .snake)
    public struct Invoice: Hashable, Sendable, Form.Coded {
        public var dunningStatus: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice.DunningStatus?

        public init(dunningStatus: ChargebeeContracts7.InvoiceRetryContexts.Request.ListQuery.Invoice.DunningStatus? = nil) {
            self.dunningStatus = dunningStatus
        }
    }
}

extension ChargebeeContracts7.InvoiceRetryContexts.Request.ListHeaders {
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

extension ChargebeeContracts7.InvoiceRetryContexts.Request.ListHeaders {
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

extension ChargebeeContracts7.InvoiceRetryContexts.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var invoice: Chargebee.Invoice
        public var invoiceRetryContext: Chargebee.InvoiceRetryContext

        @inline(never)
        public init(invoice: Chargebee.Invoice, invoiceRetryContext: Chargebee.InvoiceRetryContext) {
            self.invoice = invoice
            self.invoiceRetryContext = invoiceRetryContext
        }
    }
}
