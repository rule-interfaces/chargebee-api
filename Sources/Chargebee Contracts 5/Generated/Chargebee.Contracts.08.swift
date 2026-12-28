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

extension ChargebeeContracts5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usages: Usages.Interface, Sendable {
        public protocol Interface {
            var pdf: ChargebeeContracts5.Usages.Pdf { get }
            func list(
                _ query: ChargebeeContracts5.Usages.Request.ListQuery,
                _ headers: ChargebeeContracts5.Usages.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Usages.Reply.List
        }
    }
}

extension ChargebeeContracts5.Usages: HTTP.Interface {}

extension ChargebeeContracts5.Usages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/usages"
        HTTP.Query.form(ChargebeeContracts5.Usages.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts5.Usages.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts5.Usages {
    public enum Request {}
}

extension ChargebeeContracts5.Usages.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var id: ChargebeeContracts5.Usages.Request.ListQuery.Id?
        public var subscriptionId: ChargebeeContracts5.Usages.Request.ListQuery.SubscriptionId?
        public var usageDate: ChargebeeContracts5.Usages.Request.ListQuery.UsageDate?
        public var updatedAt: ChargebeeContracts5.Usages.Request.ListQuery.UpdatedAt?
        public var itemPriceId: ChargebeeContracts5.Usages.Request.ListQuery.ItemPriceId?
        public var invoiceId: ChargebeeContracts5.Usages.Request.ListQuery.InvoiceId?
        public var source: ChargebeeContracts5.Usages.Request.ListQuery.Source?
        public var sortBy: ChargebeeContracts5.Usages.Request.ListQuery.SortBy?

        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            id: ChargebeeContracts5.Usages.Request.ListQuery.Id? = nil,
            subscriptionId: ChargebeeContracts5.Usages.Request.ListQuery.SubscriptionId? = nil,
            usageDate: ChargebeeContracts5.Usages.Request.ListQuery.UsageDate? = nil,
            updatedAt: ChargebeeContracts5.Usages.Request.ListQuery.UpdatedAt? = nil,
            itemPriceId: ChargebeeContracts5.Usages.Request.ListQuery.ItemPriceId? = nil,
            invoiceId: ChargebeeContracts5.Usages.Request.ListQuery.InvoiceId? = nil,
            source: ChargebeeContracts5.Usages.Request.ListQuery.Source? = nil,
            sortBy: ChargebeeContracts5.Usages.Request.ListQuery.SortBy? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.id = id
            self.subscriptionId = subscriptionId
            self.usageDate = usageDate
            self.updatedAt = updatedAt
            self.itemPriceId = itemPriceId
            self.invoiceId = invoiceId
            self.source = source
            self.sortBy = sortBy
        }
    }
}

extension ChargebeeContracts5.Usages.Request {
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

extension ChargebeeContracts5.Usages {
    public enum Reply {}
}

extension ChargebeeContracts5.Usages.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts5.Usages.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts5.Usages.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts5.Usages.Request.ListQuery.InvoiceId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Usages.Request.ListQuery.InvoiceId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Usages.Request.ListQuery.Source.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Usages.Request.ListQuery.Source.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Usages.Request.ListQuery.Source.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Usages.Request.ListQuery.Source.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Usages.Request.ListQuery.Source {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adminConsole = "admin_console"
        case api
        case bulkOperation = "bulk_operation"
    }
}

extension ChargebeeContracts5.Usages.Request.ListQuery.Source {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adminConsole = "admin_console"
        case api
        case bulkOperation = "bulk_operation"
    }
}

extension ChargebeeContracts5.Usages.Request.ListQuery.Source {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adminConsole = "admin_console"
        case api
        case bulkOperation = "bulk_operation"
    }
}

extension ChargebeeContracts5.Usages.Request.ListQuery.Source {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adminConsole = "admin_console"
        case api
        case bulkOperation = "bulk_operation"
    }
}

extension ChargebeeContracts5.Usages.Request.ListQuery.SortBy.Asc {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Usages.Request.ListQuery.SortBy.Desc {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Usages.Request.ListQuery.SortBy {
    public enum Asc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case usageDate = "usage_date"
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts5.Usages.Request.ListQuery.SortBy {
    public enum Desc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case usageDate = "usage_date"
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts5.Usages.Request.ListQuery {
    @Form(keys: .snake)
    public struct Id: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Usages.Request.ListQuery {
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

extension ChargebeeContracts5.Usages.Request.ListQuery {
    @Form(keys: .snake)
    public struct UsageDate: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Usages.Request.ListQuery {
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

extension ChargebeeContracts5.Usages.Request.ListQuery {
    @Form(keys: .snake)
    public struct ItemPriceId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Usages.Request.ListQuery {
    @Form(keys: .snake)
    public struct InvoiceId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var isPresent: ChargebeeContracts5.Usages.Request.ListQuery.InvoiceId.IsPresent?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, isPresent: ChargebeeContracts5.Usages.Request.ListQuery.InvoiceId.IsPresent? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Usages.Request.ListQuery {
    @Form(keys: .snake)
    public struct Source: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Usages.Request.ListQuery.Source.Is?
        public var isNot: ChargebeeContracts5.Usages.Request.ListQuery.Source.IsNot?
        public var `in`: ChargebeeContracts5.Usages.Request.ListQuery.Source.In?
        public var notIn: ChargebeeContracts5.Usages.Request.ListQuery.Source.NotIn?

        public init(
            is: ChargebeeContracts5.Usages.Request.ListQuery.Source.Is? = nil,
            isNot: ChargebeeContracts5.Usages.Request.ListQuery.Source.IsNot? = nil,
            in: ChargebeeContracts5.Usages.Request.ListQuery.Source.In? = nil,
            notIn: ChargebeeContracts5.Usages.Request.ListQuery.Source.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Usages.Request.ListQuery {
    @Form(keys: .snake)
    public struct SortBy: Hashable, Sendable, Form.Coded {
        public var asc: ChargebeeContracts5.Usages.Request.ListQuery.SortBy.Asc?
        public var desc: ChargebeeContracts5.Usages.Request.ListQuery.SortBy.Desc?
        @Remaining
        public var additional: [String: String]

        public init(asc: ChargebeeContracts5.Usages.Request.ListQuery.SortBy.Asc? = nil, desc: ChargebeeContracts5.Usages.Request.ListQuery.SortBy.Desc? = nil, additional: [String: String] = [:]) {
            self.asc = asc
            self.desc = desc
            self.additional = additional
        }
    }
}

extension ChargebeeContracts5.Usages.Request.ListHeaders {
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

extension ChargebeeContracts5.Usages.Request.ListHeaders {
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

extension ChargebeeContracts5.Usages.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var usage: Chargebee.Usage

        public init(usage: Chargebee.Usage) {
            self.usage = usage
        }
    }
}
