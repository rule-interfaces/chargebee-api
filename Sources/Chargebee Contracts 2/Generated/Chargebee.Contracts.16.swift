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

extension ChargebeeContracts2.PaymentSources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GatewayPaymentMethodTokens: GatewayPaymentMethodTokens.Interface, Sendable {
        public protocol Interface {
            func list(
                custPaymentSourceId: String,
                _ query: ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.Request.ListQuery,
                _ headers: ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.Reply.List
        }
    }
}

extension ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens: HTTP.Interface {}

extension ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/payment_sources"
        \.custPaymentSourceId
        "gateway_payment_method_tokens"
        HTTP.Query.form(ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens {
    public enum Request {}
}

extension ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var includeDeleted: Bool?

        public init(limit: Int32? = nil, offset: String? = nil, includeDeleted: Bool? = nil) {
            self.limit = limit
            self.offset = offset
            self.includeDeleted = includeDeleted
        }
    }
}

extension ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.Request {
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

extension ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens {
    public enum Reply {}
}

extension ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.Request.ListHeaders {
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

extension ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.Request.ListHeaders {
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

extension ChargebeeContracts2.PaymentSources.GatewayPaymentMethodTokens.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var gatewayPaymentMethodToken: Chargebee.GatewayPaymentMethodToken

        public init(gatewayPaymentMethodToken: Chargebee.GatewayPaymentMethodToken) {
            self.gatewayPaymentMethodToken = gatewayPaymentMethodToken
        }
    }
}
