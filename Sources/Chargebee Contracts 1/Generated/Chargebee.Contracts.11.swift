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

extension ChargebeeContracts1.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UsageSummary: UsageSummary.Interface, Sendable {
        public protocol Interface {
            func list(
                subscriptionId: String,
                _ query: ChargebeeContracts1.Subscriptions.UsageSummary.Request.ListQuery,
                _ headers: ChargebeeContracts1.Subscriptions.UsageSummary.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.UsageSummary.Reply.List
        }
    }
}

extension ChargebeeContracts1.Subscriptions.UsageSummary: HTTP.Interface {}

extension ChargebeeContracts1.Subscriptions.UsageSummary.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/subscriptions"
        \.subscriptionId
        "usage_summary"
        HTTP.Query.form(ChargebeeContracts1.Subscriptions.UsageSummary.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.UsageSummary.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts1.Subscriptions.UsageSummary {
    public enum Request {}
}

extension ChargebeeContracts1.Subscriptions.UsageSummary.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var featureId: String
        public var limit: Int32?
        public var offset: String?
        public var windowSize: ChargebeeContracts1.Subscriptions.UsageSummary.Request.ListQuery.WindowSize?
        public var timeframeStart: Int64?
        public var timeframeEnd: Int64?
        public var groupBy: [String]?
        public var attributes: ChargebeeContracts1.Subscriptions.UsageSummary.Request.ListQuery.Attributes?

        public init(
            featureId: String,
            limit: Int32? = nil,
            offset: String? = nil,
            windowSize: ChargebeeContracts1.Subscriptions.UsageSummary.Request.ListQuery.WindowSize? = nil,
            timeframeStart: Int64? = nil,
            timeframeEnd: Int64? = nil,
            groupBy: [String]? = nil,
            attributes: ChargebeeContracts1.Subscriptions.UsageSummary.Request.ListQuery.Attributes? = nil
        ) {
            self.featureId = featureId
            self.limit = limit
            self.offset = offset
            self.windowSize = windowSize
            self.timeframeStart = timeframeStart
            self.timeframeEnd = timeframeEnd
            self.groupBy = groupBy
            self.attributes = attributes
        }
    }
}

extension ChargebeeContracts1.Subscriptions.UsageSummary.Request {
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

extension ChargebeeContracts1.Subscriptions.UsageSummary {
    public enum Reply {}
}

extension ChargebeeContracts1.Subscriptions.UsageSummary.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts1.Subscriptions.UsageSummary.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts1.Subscriptions.UsageSummary.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts1.Subscriptions.UsageSummary.Request.ListQuery.WindowSize {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.UsageSummary.Request.ListQuery {
    public enum WindowSize: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case month
        case week
        case day
        case hour
        case minute
    }
}

extension ChargebeeContracts1.Subscriptions.UsageSummary.Request.ListQuery {
    @Form(keys: .snake)
    public struct Attributes: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts1.Subscriptions.UsageSummary.Request.ListHeaders {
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

extension ChargebeeContracts1.Subscriptions.UsageSummary.Request.ListHeaders {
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

extension ChargebeeContracts1.Subscriptions.UsageSummary.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var usageSummary: Chargebee.UsageSummary

        public init(usageSummary: Chargebee.UsageSummary) {
            self.usageSummary = usageSummary
        }
    }
}
