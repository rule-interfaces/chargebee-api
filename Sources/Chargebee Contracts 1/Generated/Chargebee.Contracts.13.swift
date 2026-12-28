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

extension ChargebeeContracts1.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApplicableAlerts: ApplicableAlerts.Interface, Sendable {
        public protocol Interface {
            func list(
                subscriptionId: String,
                _ query: ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery,
                _ headers: ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.ApplicableAlerts.Reply.List
        }
    }
}

extension ChargebeeContracts1.Subscriptions.ApplicableAlerts: HTTP.Interface {}

extension ChargebeeContracts1.Subscriptions.ApplicableAlerts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/subscriptions"
        \.subscriptionId
        "applicable_alerts"
        HTTP.Query.form(ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts1.Subscriptions.ApplicableAlerts {
    public enum Request {}
}

extension ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var status: ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery.Status?
        public var type: ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery.TypeValue?

        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            status: ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery.Status? = nil,
            type: ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery.TypeValue? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.status = status
            self.type = type
        }
    }
}

extension ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request {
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

extension ChargebeeContracts1.Subscriptions.ApplicableAlerts {
    public enum Reply {}
}

extension ChargebeeContracts1.Subscriptions.ApplicableAlerts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts1.Subscriptions.ApplicableAlerts.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts1.Subscriptions.ApplicableAlerts.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enabled
        case disabled
    }
}

extension ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery.TypeValue.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery.TypeValue {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case usageExceeded = "usage_exceeded"
        case spendExceeded = "spend_exceeded"
        case creditBalanceDropped = "credit_balance_dropped"
    }
}

extension ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery.Status.Is?

        public init(is: ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery.Status.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery {
    @Form(keys: .snake)
    public struct TypeValue: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery.TypeValue.Is?

        public init(is: ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListQuery.TypeValue.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListHeaders {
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

extension ChargebeeContracts1.Subscriptions.ApplicableAlerts.Request.ListHeaders {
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

extension ChargebeeContracts1.Subscriptions.ApplicableAlerts.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var alert: Chargebee.Alert

        public init(alert: Chargebee.Alert) {
            self.alert = alert
        }
    }
}
