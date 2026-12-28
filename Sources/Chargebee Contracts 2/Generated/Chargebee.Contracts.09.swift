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

extension ChargebeeContracts2.Customers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentVouchers: PaymentVouchers.Interface, Sendable {
        public protocol Interface {
            func list(
                customerId: String,
                _ query: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery,
                _ headers: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.Customers.PaymentVouchers.Reply.List
        }
    }
}

extension ChargebeeContracts2.Customers.PaymentVouchers: HTTP.Interface {}

extension ChargebeeContracts2.Customers.PaymentVouchers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/customers"
        \.customerId
        "payment_vouchers"
        HTTP.Query.form(ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts2.Customers.PaymentVouchers.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts2.Customers.PaymentVouchers {
    public enum Request {}
}

extension ChargebeeContracts2.Customers.PaymentVouchers.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var status: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.Status?
        public var sortBy: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.SortBy?

        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            status: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.Status? = nil,
            sortBy: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.SortBy? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.status = status
            self.sortBy = sortBy
        }
    }
}

extension ChargebeeContracts2.Customers.PaymentVouchers.Request {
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

extension ChargebeeContracts2.Customers.PaymentVouchers {
    public enum Reply {}
}

extension ChargebeeContracts2.Customers.PaymentVouchers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts2.Customers.PaymentVouchers.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts2.Customers.PaymentVouchers.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case consumed
        case expired
        case failure
    }
}

extension ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case consumed
        case expired
        case failure
    }
}

extension ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case consumed
        case expired
        case failure
    }
}

extension ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case consumed
        case expired
        case failure
    }
}

extension ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.SortBy.Asc {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.SortBy.Desc {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.SortBy {
    public enum Asc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case date
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.SortBy {
    public enum Desc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case date
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.Status.Is?
        public var isNot: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.Status.IsNot?
        public var `in`: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.Status.In?
        public var notIn: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.Status.NotIn?

        public init(
            is: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.Status.Is? = nil,
            isNot: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.Status.IsNot? = nil,
            in: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.Status.In? = nil,
            notIn: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery {
    @Form(keys: .snake)
    public struct SortBy: Hashable, Sendable, Form.Coded {
        public var asc: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.SortBy.Asc?
        public var desc: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.SortBy.Desc?
        @Remaining
        public var additional: [String: String]

        public init(
            asc: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.SortBy.Asc? = nil,
            desc: ChargebeeContracts2.Customers.PaymentVouchers.Request.ListQuery.SortBy.Desc? = nil,
            additional: [String: String] = [:]
        ) {
            self.asc = asc
            self.desc = desc
            self.additional = additional
        }
    }
}

extension ChargebeeContracts2.Customers.PaymentVouchers.Request.ListHeaders {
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

extension ChargebeeContracts2.Customers.PaymentVouchers.Request.ListHeaders {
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

extension ChargebeeContracts2.Customers.PaymentVouchers.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var paymentVoucher: Chargebee.PaymentVoucher

        public init(paymentVoucher: Chargebee.PaymentVoucher) {
            self.paymentVoucher = paymentVoucher
        }
    }
}
