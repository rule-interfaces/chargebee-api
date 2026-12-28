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
    public struct RenewalEstimate: RenewalEstimate.Interface, Sendable {
        public protocol Interface {
            func get(
                subscriptionId: String,
                _ query: ChargebeeContracts1.Subscriptions.RenewalEstimate.Request.GetQuery,
                _ headers: ChargebeeContracts1.Subscriptions.RenewalEstimate.Request.GetHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.RenewalEstimate.Reply.Get
        }
    }
}

extension ChargebeeContracts1.Subscriptions.RenewalEstimate: HTTP.Interface {}

extension ChargebeeContracts1.Subscriptions.RenewalEstimate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/subscriptions"
        \.subscriptionId
        "renewal_estimate"
        HTTP.Query.form(ChargebeeContracts1.Subscriptions.RenewalEstimate.Request.GetQuery.self)
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.RenewalEstimate.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts1.Subscriptions.RenewalEstimate {
    public enum Request {}
}

extension ChargebeeContracts1.Subscriptions.RenewalEstimate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeDelayedCharges: Bool?
        public var useExistingBalances: Bool?
        public var ignoreScheduledCancellation: Bool?
        public var ignoreScheduledChanges: Bool?
        public var excludeTaxType: ChargebeeContracts1.Subscriptions.RenewalEstimate.Request.GetQuery.ExcludeTaxType?

        public init(
            includeDelayedCharges: Bool? = nil,
            useExistingBalances: Bool? = nil,
            ignoreScheduledCancellation: Bool? = nil,
            ignoreScheduledChanges: Bool? = nil,
            excludeTaxType: ChargebeeContracts1.Subscriptions.RenewalEstimate.Request.GetQuery.ExcludeTaxType? = nil
        ) {
            self.includeDelayedCharges = includeDelayedCharges
            self.useExistingBalances = useExistingBalances
            self.ignoreScheduledCancellation = ignoreScheduledCancellation
            self.ignoreScheduledChanges = ignoreScheduledChanges
            self.excludeTaxType = excludeTaxType
        }
    }
}

extension ChargebeeContracts1.Subscriptions.RenewalEstimate.Request {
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

extension ChargebeeContracts1.Subscriptions.RenewalEstimate {
    public enum Reply {}
}

extension ChargebeeContracts1.Subscriptions.RenewalEstimate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var estimate: Chargebee.Estimate

        @inline(never)
        public init(estimate: Chargebee.Estimate) {
            self.estimate = estimate
        }
    }
}

extension ChargebeeContracts1.Subscriptions.RenewalEstimate.Request.GetQuery.ExcludeTaxType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.RenewalEstimate.Request.GetQuery {
    public enum ExcludeTaxType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case exclusive
        case none
    }
}

extension ChargebeeContracts1.Subscriptions.RenewalEstimate.Request.GetHeaders {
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

extension ChargebeeContracts1.Subscriptions.RenewalEstimate.Request.GetHeaders {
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
