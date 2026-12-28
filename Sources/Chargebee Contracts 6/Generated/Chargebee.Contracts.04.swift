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

extension ChargebeeContracts6.CustomFieldConfigs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Retrieve: Retrieve.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ChargebeeContracts6.CustomFieldConfigs.Retrieve.Request.GetQuery,
                _ headers: ChargebeeContracts6.CustomFieldConfigs.Retrieve.Request.GetHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts6.CustomFieldConfigs.Retrieve.Reply.Get
        }
    }
}

extension ChargebeeContracts6.CustomFieldConfigs.Retrieve: HTTP.Interface {}

extension ChargebeeContracts6.CustomFieldConfigs.Retrieve.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/custom_field_configs/retrieve"
        HTTP.Query.form(ChargebeeContracts6.CustomFieldConfigs.Retrieve.Request.GetQuery.self)
        HTTP.Header.record(ChargebeeContracts6.CustomFieldConfigs.Retrieve.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts6.CustomFieldConfigs.Retrieve {
    public enum Request {}
}

extension ChargebeeContracts6.CustomFieldConfigs.Retrieve.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var entityType: ChargebeeContracts6.CustomFieldConfigs.Retrieve.Request.GetQuery.EntityType
        public var apiName: String

        public init(entityType: ChargebeeContracts6.CustomFieldConfigs.Retrieve.Request.GetQuery.EntityType, apiName: String) {
            self.entityType = entityType
            self.apiName = apiName
        }
    }
}

extension ChargebeeContracts6.CustomFieldConfigs.Retrieve.Request {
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

extension ChargebeeContracts6.CustomFieldConfigs.Retrieve {
    public enum Reply {}
}

extension ChargebeeContracts6.CustomFieldConfigs.Retrieve.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var customFieldConfig: Chargebee.CustomFieldConfig

        public init(customFieldConfig: Chargebee.CustomFieldConfig) {
            self.customFieldConfig = customFieldConfig
        }
    }
}

extension ChargebeeContracts6.CustomFieldConfigs.Retrieve.Request.GetQuery.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.CustomFieldConfigs.Retrieve.Request.GetQuery {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer
        case subscription
        case plan
        case addon
        case invoice
        case creditNote = "credit_note"
        case itemFamily = "item_family"
        case planItem = "plan_item"
        case addonItem = "addon_item"
        case chargeItem = "charge_item"
        case planPrice = "plan_price"
        case addonPrice = "addon_price"
        case chargePrice = "charge_price"
        case coupon
        case quote
    }
}

extension ChargebeeContracts6.CustomFieldConfigs.Retrieve.Request.GetHeaders {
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

extension ChargebeeContracts6.CustomFieldConfigs.Retrieve.Request.GetHeaders {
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
