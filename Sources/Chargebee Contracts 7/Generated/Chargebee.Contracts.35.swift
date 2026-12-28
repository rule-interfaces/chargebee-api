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

extension ChargebeeContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Meters: Meters.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: ChargebeeContracts7.Meters.Request.ListQuery,
                _ headers: ChargebeeContracts7.Meters.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Meters.Reply.List
        }
    }
}

extension ChargebeeContracts7.Meters: HTTP.Interface {}

extension ChargebeeContracts7.Meters.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/meters"
        HTTP.Query.form(ChargebeeContracts7.Meters.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts7.Meters.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts7.Meters {
    public enum Request {}
}

extension ChargebeeContracts7.Meters.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var name: ChargebeeContracts7.Meters.Request.ListQuery.Name?
        public var sortBy: ChargebeeContracts7.Meters.Request.ListQuery.SortBy?

        public init(limit: Int32? = nil, offset: String? = nil, name: ChargebeeContracts7.Meters.Request.ListQuery.Name? = nil, sortBy: ChargebeeContracts7.Meters.Request.ListQuery.SortBy? = nil) {
            self.limit = limit
            self.offset = offset
            self.name = name
            self.sortBy = sortBy
        }
    }
}

extension ChargebeeContracts7.Meters.Request {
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

extension ChargebeeContracts7.Meters {
    public enum Reply {}
}

extension ChargebeeContracts7.Meters.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts7.Meters.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts7.Meters.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts7.Meters.Request.ListQuery.SortBy.Asc {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Meters.Request.ListQuery.SortBy.Desc {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Meters.Request.ListQuery.SortBy {
    public enum Asc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts7.Meters.Request.ListQuery.SortBy {
    public enum Desc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts7.Meters.Request.ListQuery {
    @Form(keys: .snake)
    public struct Name: Hashable, Sendable, Form.Coded {
        public var startsWith: String?
        public var `is`: String?

        public init(startsWith: String? = nil, is: String? = nil) {
            self.startsWith = startsWith
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts7.Meters.Request.ListQuery {
    @Form(keys: .snake)
    public struct SortBy: Hashable, Sendable, Form.Coded {
        public var asc: ChargebeeContracts7.Meters.Request.ListQuery.SortBy.Asc?
        public var desc: ChargebeeContracts7.Meters.Request.ListQuery.SortBy.Desc?
        @Remaining
        public var additional: [String: String]

        public init(asc: ChargebeeContracts7.Meters.Request.ListQuery.SortBy.Asc? = nil, desc: ChargebeeContracts7.Meters.Request.ListQuery.SortBy.Desc? = nil, additional: [String: String] = [:]) {
            self.asc = asc
            self.desc = desc
            self.additional = additional
        }
    }
}

extension ChargebeeContracts7.Meters.Request.ListHeaders {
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

extension ChargebeeContracts7.Meters.Request.ListHeaders {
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

extension ChargebeeContracts7.Meters.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var meter: Chargebee.Meter

        public init(meter: Chargebee.Meter) {
            self.meter = meter
        }
    }
}
