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
    public struct OmnichannelOneTimeOrders: OmnichannelOneTimeOrders.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery,
                _ headers: ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OmnichannelOneTimeOrders.Reply.List
            func get(
                omnichannelOneTimeOrderId: String,
                _ headers: ChargebeeContracts7.OmnichannelOneTimeOrders.Request.GetHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OmnichannelOneTimeOrders.Reply.Get
        }
    }
}

extension ChargebeeContracts7.OmnichannelOneTimeOrders: HTTP.Interface {}

extension ChargebeeContracts7.OmnichannelOneTimeOrders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/omnichannel_one_time_orders"
        HTTP.Query.form(ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/omnichannel_one_time_orders"
        \.omnichannelOneTimeOrderId
        HTTP.Header.record(ChargebeeContracts7.OmnichannelOneTimeOrders.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts7.OmnichannelOneTimeOrders {
    public enum Request {}
}

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var source: ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.Source?
        public var customerId: ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.CustomerId?

        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            source: ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.Source? = nil,
            customerId: ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.CustomerId? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.source = source
            self.customerId = customerId
        }
    }
}

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Request {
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

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Request {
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

extension ChargebeeContracts7.OmnichannelOneTimeOrders {
    public enum Reply {}
}

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts7.OmnichannelOneTimeOrders.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts7.OmnichannelOneTimeOrders.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var omnichannelOneTimeOrder: Chargebee.OmnichannelOneTimeOrder

        public init(omnichannelOneTimeOrder: Chargebee.OmnichannelOneTimeOrder) {
            self.omnichannelOneTimeOrder = omnichannelOneTimeOrder
        }
    }
}

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.Source.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.Source.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.Source.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.Source.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.Source {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case appleAppStore = "apple_app_store"
        case googlePlayStore = "google_play_store"
        case roku
        case amazonAppStore = "amazon_app_store"
    }
}

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.Source {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case appleAppStore = "apple_app_store"
        case googlePlayStore = "google_play_store"
        case roku
        case amazonAppStore = "amazon_app_store"
    }
}

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.Source {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case appleAppStore = "apple_app_store"
        case googlePlayStore = "google_play_store"
        case roku
        case amazonAppStore = "amazon_app_store"
    }
}

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.Source {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case appleAppStore = "apple_app_store"
        case googlePlayStore = "google_play_store"
        case roku
        case amazonAppStore = "amazon_app_store"
    }
}

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery {
    @Form(keys: .snake)
    public struct Source: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.Source.Is?
        public var isNot: ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.Source.IsNot?
        public var `in`: ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.Source.In?
        public var notIn: ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.Source.NotIn?

        public init(
            is: ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.Source.Is? = nil,
            isNot: ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.Source.IsNot? = nil,
            in: ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.Source.In? = nil,
            notIn: ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery.Source.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListQuery {
    @Form(keys: .snake)
    public struct CustomerId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListHeaders {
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

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Request.ListHeaders {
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

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var omnichannelOneTimeOrder: Chargebee.OmnichannelOneTimeOrder

        public init(omnichannelOneTimeOrder: Chargebee.OmnichannelOneTimeOrder) {
            self.omnichannelOneTimeOrder = omnichannelOneTimeOrder
        }
    }
}

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Request.GetHeaders {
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

extension ChargebeeContracts7.OmnichannelOneTimeOrders.Request.GetHeaders {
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
