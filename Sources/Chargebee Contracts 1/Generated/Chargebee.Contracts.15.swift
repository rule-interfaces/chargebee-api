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

extension ChargebeeContracts1.Subscriptions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreditRates: CreditRates.Interface, Sendable {
        public protocol Interface {
            func list(
                subscriptionId: String,
                _ query: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery,
                _ headers: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.CreditRates.Reply.List
        }
    }
}

extension ChargebeeContracts1.Subscriptions.CreditRates: HTTP.Interface {}

extension ChargebeeContracts1.Subscriptions.CreditRates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/subscriptions"
        \.subscriptionId
        "credit_rates"
        HTTP.Query.form(ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.CreditRates.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts1.Subscriptions.CreditRates {
    public enum Request {}
}

extension ChargebeeContracts1.Subscriptions.CreditRates.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var meteredFeatureId: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.MeteredFeatureId?
        public var creditUnitId: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.CreditUnitId?
        public var status: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.Status?
        public var isOverridden: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.IsOverridden?
        public var sortBy: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.SortBy?

        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            meteredFeatureId: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.MeteredFeatureId? = nil,
            creditUnitId: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.CreditUnitId? = nil,
            status: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.Status? = nil,
            isOverridden: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.IsOverridden? = nil,
            sortBy: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.SortBy? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.meteredFeatureId = meteredFeatureId
            self.creditUnitId = creditUnitId
            self.status = status
            self.isOverridden = isOverridden
            self.sortBy = sortBy
        }
    }
}

extension ChargebeeContracts1.Subscriptions.CreditRates.Request {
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

extension ChargebeeContracts1.Subscriptions.CreditRates {
    public enum Reply {}
}

extension ChargebeeContracts1.Subscriptions.CreditRates.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts1.Subscriptions.CreditRates.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts1.Subscriptions.CreditRates.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.IsOverridden.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.IsOverridden {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.SortBy.Asc {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.SortBy.Desc {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.SortBy {
    public enum Asc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case effectiveFrom = "effective_from"
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.SortBy {
    public enum Desc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case effectiveFrom = "effective_from"
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery {
    @Form(keys: .snake)
    public struct MeteredFeatureId: Hashable, Sendable, Form.Coded {
        public var `in`: String?
        public var `is`: String?

        public init(in: String? = nil, is: String? = nil) {
            self.`in` = `in`
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery {
    @Form(keys: .snake)
    public struct CreditUnitId: Hashable, Sendable, Form.Coded {
        public var `is`: String?

        public init(is: String? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.Status.Is?

        public init(is: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.Status.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery {
    @Form(keys: .snake)
    public struct IsOverridden: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.IsOverridden.Is?

        public init(is: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.IsOverridden.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery {
    @Form(keys: .snake)
    public struct SortBy: Hashable, Sendable, Form.Coded {
        public var asc: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.SortBy.Asc?
        public var desc: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.SortBy.Desc?
        @Remaining
        public var additional: [String: String]

        public init(
            asc: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.SortBy.Asc? = nil,
            desc: ChargebeeContracts1.Subscriptions.CreditRates.Request.ListQuery.SortBy.Desc? = nil,
            additional: [String: String] = [:]
        ) {
            self.asc = asc
            self.desc = desc
            self.additional = additional
        }
    }
}

extension ChargebeeContracts1.Subscriptions.CreditRates.Request.ListHeaders {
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

extension ChargebeeContracts1.Subscriptions.CreditRates.Request.ListHeaders {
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

extension ChargebeeContracts1.Subscriptions.CreditRates.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var subscriptionCreditRate: Chargebee.SubscriptionCreditRate

        @inline(never)
        public init(subscriptionCreditRate: Chargebee.SubscriptionCreditRate) {
            self.subscriptionCreditRate = subscriptionCreditRate
        }
    }
}
