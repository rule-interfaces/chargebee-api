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

extension ChargebeeContracts8.BusinessRulesets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func get(
                businessRulesetId: String,
                _ query: ChargebeeContracts8.BusinessRulesets.Rules.Request.GetQuery,
                _ headers: ChargebeeContracts8.BusinessRulesets.Rules.Request.GetHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts8.BusinessRulesets.Rules.Reply.Get
        }
    }
}

extension ChargebeeContracts8.BusinessRulesets.Rules: HTTP.Interface {}

extension ChargebeeContracts8.BusinessRulesets.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/business_rulesets"
        \.businessRulesetId
        "rules"
        HTTP.Query.form(ChargebeeContracts8.BusinessRulesets.Rules.Request.GetQuery.self)
        HTTP.Header.record(ChargebeeContracts8.BusinessRulesets.Rules.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts8.BusinessRulesets.Rules {
    public enum Request {}
}

extension ChargebeeContracts8.BusinessRulesets.Rules.Request {
    @Form(keys: .snake)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var active: ChargebeeContracts8.BusinessRulesets.Rules.Request.GetQuery.Active?

        public init(limit: Int32? = nil, offset: String? = nil, active: ChargebeeContracts8.BusinessRulesets.Rules.Request.GetQuery.Active? = nil) {
            self.limit = limit
            self.offset = offset
            self.active = active
        }
    }
}

extension ChargebeeContracts8.BusinessRulesets.Rules.Request {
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

extension ChargebeeContracts8.BusinessRulesets.Rules {
    public enum Reply {}
}

extension ChargebeeContracts8.BusinessRulesets.Rules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var businessRulesetRule: Chargebee.BusinessRulesetRule

        public init(businessRulesetRule: Chargebee.BusinessRulesetRule) {
            self.businessRulesetRule = businessRulesetRule
        }
    }
}

extension ChargebeeContracts8.BusinessRulesets.Rules.Request.GetQuery.Active.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts8.BusinessRulesets.Rules.Request.GetQuery.Active {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts8.BusinessRulesets.Rules.Request.GetQuery {
    @Form(keys: .snake)
    public struct Active: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts8.BusinessRulesets.Rules.Request.GetQuery.Active.Is?

        public init(is: ChargebeeContracts8.BusinessRulesets.Rules.Request.GetQuery.Active.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts8.BusinessRulesets.Rules.Request.GetHeaders {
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

extension ChargebeeContracts8.BusinessRulesets.Rules.Request.GetHeaders {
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
