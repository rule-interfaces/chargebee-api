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

extension ChargebeeContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomFieldConfigs: CustomFieldConfigs.Interface, Sendable {
        public protocol Interface {
            var retrieve: ChargebeeContracts6.CustomFieldConfigs.Retrieve { get }
            func list(
                _ query: ChargebeeContracts6.CustomFieldConfigs.Request.ListQuery,
                _ headers: ChargebeeContracts6.CustomFieldConfigs.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts6.CustomFieldConfigs.Reply.List
        }
    }
}

extension ChargebeeContracts6.CustomFieldConfigs: HTTP.Interface {}

extension ChargebeeContracts6.CustomFieldConfigs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/custom_field_configs"
        HTTP.Query.form(ChargebeeContracts6.CustomFieldConfigs.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts6.CustomFieldConfigs.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts6.CustomFieldConfigs {
    public enum Request {}
}

extension ChargebeeContracts6.CustomFieldConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var entityType: ChargebeeContracts6.CustomFieldConfigs.Request.ListQuery.EntityType?

        public init(limit: Int32? = nil, offset: String? = nil, entityType: ChargebeeContracts6.CustomFieldConfigs.Request.ListQuery.EntityType? = nil) {
            self.limit = limit
            self.offset = offset
            self.entityType = entityType
        }
    }
}

extension ChargebeeContracts6.CustomFieldConfigs.Request {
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

extension ChargebeeContracts6.CustomFieldConfigs {
    public enum Reply {}
}

extension ChargebeeContracts6.CustomFieldConfigs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts6.CustomFieldConfigs.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts6.CustomFieldConfigs.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts6.CustomFieldConfigs.Request.ListQuery.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.CustomFieldConfigs.Request.ListQuery {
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

extension ChargebeeContracts6.CustomFieldConfigs.Request.ListHeaders {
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

extension ChargebeeContracts6.CustomFieldConfigs.Request.ListHeaders {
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

extension ChargebeeContracts6.CustomFieldConfigs.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var customFieldConfig: Chargebee.CustomFieldConfig

        public init(customFieldConfig: Chargebee.CustomFieldConfig) {
            self.customFieldConfig = customFieldConfig
        }
    }
}
