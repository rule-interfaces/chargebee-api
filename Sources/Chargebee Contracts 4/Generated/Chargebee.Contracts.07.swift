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

extension ChargebeeContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disputes: Disputes.Interface, Sendable {
        public protocol Interface {
            func get(disputeId: String, _ headers: ChargebeeContracts4.Disputes.Request.GetHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts4.Disputes.Reply.Get
            func list(
                _ query: ChargebeeContracts4.Disputes.Request.ListQuery,
                _ headers: ChargebeeContracts4.Disputes.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Disputes.Reply.List
        }
    }
}

extension ChargebeeContracts4.Disputes: HTTP.Interface {}

extension ChargebeeContracts4.Disputes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/disputes"
        \.disputeId
        HTTP.Header.record(ChargebeeContracts4.Disputes.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts4.Disputes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/disputes"
        HTTP.Query.form(ChargebeeContracts4.Disputes.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts4.Disputes.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts4.Disputes {
    public enum Request {}
}

extension ChargebeeContracts4.Disputes.Request {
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

extension ChargebeeContracts4.Disputes.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var id: ChargebeeContracts4.Disputes.Request.ListQuery.Id?
        public var status: ChargebeeContracts4.Disputes.Request.ListQuery.Status?
        public var type: ChargebeeContracts4.Disputes.Request.ListQuery.TypeValue?
        public var customerId: ChargebeeContracts4.Disputes.Request.ListQuery.CustomerId?
        public var transactionId: ChargebeeContracts4.Disputes.Request.ListQuery.TransactionId?
        public var amount: ChargebeeContracts4.Disputes.Request.ListQuery.Amount?
        public var createdAt: ChargebeeContracts4.Disputes.Request.ListQuery.CreatedAt?

        @inline(never)
        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            id: ChargebeeContracts4.Disputes.Request.ListQuery.Id? = nil,
            status: ChargebeeContracts4.Disputes.Request.ListQuery.Status? = nil,
            type: ChargebeeContracts4.Disputes.Request.ListQuery.TypeValue? = nil,
            customerId: ChargebeeContracts4.Disputes.Request.ListQuery.CustomerId? = nil,
            transactionId: ChargebeeContracts4.Disputes.Request.ListQuery.TransactionId? = nil,
            amount: ChargebeeContracts4.Disputes.Request.ListQuery.Amount? = nil,
            createdAt: ChargebeeContracts4.Disputes.Request.ListQuery.CreatedAt? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.id = id
            self.status = status
            self.type = type
            self.customerId = customerId
            self.transactionId = transactionId
            self.amount = amount
            self.createdAt = createdAt
        }
    }
}

extension ChargebeeContracts4.Disputes.Request {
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

extension ChargebeeContracts4.Disputes {
    public enum Reply {}
}

extension ChargebeeContracts4.Disputes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var dispute: Chargebee.Dispute

        public init(dispute: Chargebee.Dispute) {
            self.dispute = dispute
        }
    }
}

extension ChargebeeContracts4.Disputes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts4.Disputes.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts4.Disputes.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts4.Disputes.Request.GetHeaders {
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

extension ChargebeeContracts4.Disputes.Request.GetHeaders {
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

extension ChargebeeContracts4.Disputes.Request.ListQuery.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Disputes.Request.ListQuery.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Disputes.Request.ListQuery.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Disputes.Request.ListQuery.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Disputes.Request.ListQuery.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case initiated
        case fundsWithdrawn = "funds_withdrawn"
        case inReview = "in_review"
        case cancelled
        case lost
        case won
    }
}

extension ChargebeeContracts4.Disputes.Request.ListQuery.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case initiated
        case fundsWithdrawn = "funds_withdrawn"
        case inReview = "in_review"
        case cancelled
        case lost
        case won
    }
}

extension ChargebeeContracts4.Disputes.Request.ListQuery.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case initiated
        case fundsWithdrawn = "funds_withdrawn"
        case inReview = "in_review"
        case cancelled
        case lost
        case won
    }
}

extension ChargebeeContracts4.Disputes.Request.ListQuery.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case initiated
        case fundsWithdrawn = "funds_withdrawn"
        case inReview = "in_review"
        case cancelled
        case lost
        case won
    }
}

extension ChargebeeContracts4.Disputes.Request.ListQuery.TypeValue.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Disputes.Request.ListQuery.TypeValue.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Disputes.Request.ListQuery.TypeValue.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Disputes.Request.ListQuery.TypeValue.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Disputes.Request.ListQuery.TypeValue {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargeback
        case inquiry
    }
}

extension ChargebeeContracts4.Disputes.Request.ListQuery.TypeValue {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargeback
        case inquiry
    }
}

extension ChargebeeContracts4.Disputes.Request.ListQuery.TypeValue {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargeback
        case inquiry
    }
}

extension ChargebeeContracts4.Disputes.Request.ListQuery.TypeValue {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case chargeback
        case inquiry
    }
}

extension ChargebeeContracts4.Disputes.Request.ListQuery {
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

extension ChargebeeContracts4.Disputes.Request.ListQuery {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts4.Disputes.Request.ListQuery.Status.Is?
        public var isNot: ChargebeeContracts4.Disputes.Request.ListQuery.Status.IsNot?
        public var `in`: ChargebeeContracts4.Disputes.Request.ListQuery.Status.In?
        public var notIn: ChargebeeContracts4.Disputes.Request.ListQuery.Status.NotIn?

        public init(
            is: ChargebeeContracts4.Disputes.Request.ListQuery.Status.Is? = nil,
            isNot: ChargebeeContracts4.Disputes.Request.ListQuery.Status.IsNot? = nil,
            in: ChargebeeContracts4.Disputes.Request.ListQuery.Status.In? = nil,
            notIn: ChargebeeContracts4.Disputes.Request.ListQuery.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts4.Disputes.Request.ListQuery {
    @Form(keys: .snake)
    public struct TypeValue: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts4.Disputes.Request.ListQuery.TypeValue.Is?
        public var isNot: ChargebeeContracts4.Disputes.Request.ListQuery.TypeValue.IsNot?
        public var `in`: ChargebeeContracts4.Disputes.Request.ListQuery.TypeValue.In?
        public var notIn: ChargebeeContracts4.Disputes.Request.ListQuery.TypeValue.NotIn?

        public init(
            is: ChargebeeContracts4.Disputes.Request.ListQuery.TypeValue.Is? = nil,
            isNot: ChargebeeContracts4.Disputes.Request.ListQuery.TypeValue.IsNot? = nil,
            in: ChargebeeContracts4.Disputes.Request.ListQuery.TypeValue.In? = nil,
            notIn: ChargebeeContracts4.Disputes.Request.ListQuery.TypeValue.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts4.Disputes.Request.ListQuery {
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

extension ChargebeeContracts4.Disputes.Request.ListQuery {
    @Form(keys: .snake)
    public struct TransactionId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts4.Disputes.Request.ListQuery {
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

extension ChargebeeContracts4.Disputes.Request.ListQuery {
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

extension ChargebeeContracts4.Disputes.Request.ListHeaders {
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

extension ChargebeeContracts4.Disputes.Request.ListHeaders {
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

extension ChargebeeContracts4.Disputes.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var dispute: Chargebee.Dispute

        public init(dispute: Chargebee.Dispute) {
            self.dispute = dispute
        }
    }
}
