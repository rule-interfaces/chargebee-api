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
    public struct EntitlementOverrides: EntitlementOverrides.Interface, Sendable {
        public protocol Interface {
            func list(
                subscriptionId: String,
                _ query: ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.ListQuery,
                _ headers: ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.EntitlementOverrides.Reply.List
            func create(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.CreateHeaders,
                _ request: ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.EntitlementOverrides.Reply.Create
        }
    }
}

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides: HTTP.Interface {}

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/subscriptions"
        \.subscriptionId
        "entitlement_overrides"
        HTTP.Query.form(ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "entitlement_overrides"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.Create.self)
    }
}

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides {
    public enum Request {}
}

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?

        public init(limit: Int32? = nil, offset: String? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request {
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

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var chargebeeRequestOriginDevice: String?
        public var chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>?
        public var chargebeeRequestOriginIp: String?
        public var chargebeeEventActions: String?
        public var chargebeeEventEmail: String?
        public var chargebeeEventWebhook: String?
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var action: ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.Create.Action?
        public var entitlementOverrides: ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.Create.EntitlementOverrides?

        public init(
            action: ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.Create.Action? = nil,
            entitlementOverrides: ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.Create.EntitlementOverrides? = nil
        ) {
            self.action = action
            self.entitlementOverrides = entitlementOverrides
        }
    }
}

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides {
    public enum Reply {}
}

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts1.Subscriptions.EntitlementOverrides.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts1.Subscriptions.EntitlementOverrides.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts1.Subscriptions.EntitlementOverrides.Reply.Create.List]

        public init(list: [ChargebeeContracts1.Subscriptions.EntitlementOverrides.Reply.Create.List]) {
            self.list = list
        }
    }
}

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.ListHeaders {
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

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.ListHeaders {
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

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var entitlementOverride: Chargebee.EntitlementOverride

        public init(entitlementOverride: Chargebee.EntitlementOverride) {
            self.entitlementOverride = entitlementOverride
        }
    }
}

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.CreateHeaders {
    public static var names: [String] {
        [
            "chargebee-request-origin-device",
            "chargebee-request-origin-user",
            "chargebee-request-origin-user-encoded",
            "chargebee-request-origin-ip",
            "chargebee-event-actions",
            "chargebee-event-email",
            "chargebee-event-webhook",
            "chargebee-business-entity-id",
        ]
    }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(
            chargebeeRequestOriginDevice: values.chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: values.chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: values.chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: values.chargebeeRequestOriginIp,
            chargebeeEventActions: values.chargebeeEventActions,
            chargebeeEventEmail: values.chargebeeEventEmail,
            chargebeeEventWebhook: values.chargebeeEventWebhook,
            chargebeeBusinessEntityId: values.chargebeeBusinessEntityId
        )
    }

    public var values: Values {
        .init(
            chargebeeRequestOriginDevice: chargebeeRequestOriginDevice,
            chargebeeRequestOriginUser: chargebeeRequestOriginUser,
            chargebeeRequestOriginUserEncoded: chargebeeRequestOriginUserEncoded,
            chargebeeRequestOriginIp: chargebeeRequestOriginIp,
            chargebeeEventActions: chargebeeEventActions,
            chargebeeEventEmail: chargebeeEventEmail,
            chargebeeEventWebhook: chargebeeEventWebhook,
            chargebeeBusinessEntityId: chargebeeBusinessEntityId
        )
    }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.CreateHeaders {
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
        @Named("chargebee-event-actions")
        public var chargebeeEventActions: String?
        @Named("chargebee-event-email")
        public var chargebeeEventEmail: String?
        @Named("chargebee-event-webhook")
        public var chargebeeEventWebhook: String?
        @Named("chargebee-business-entity-id")
        public var chargebeeBusinessEntityId: String?

        public init(
            chargebeeRequestOriginDevice: String? = nil,
            chargebeeRequestOriginUser: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginUserEncoded: Coder::Coder.Text<Email::Email.Address>? = nil,
            chargebeeRequestOriginIp: String? = nil,
            chargebeeEventActions: String? = nil,
            chargebeeEventEmail: String? = nil,
            chargebeeEventWebhook: String? = nil,
            chargebeeBusinessEntityId: String? = nil
        ) {
            self.chargebeeRequestOriginDevice = chargebeeRequestOriginDevice
            self.chargebeeRequestOriginUser = chargebeeRequestOriginUser
            self.chargebeeRequestOriginUserEncoded = chargebeeRequestOriginUserEncoded
            self.chargebeeRequestOriginIp = chargebeeRequestOriginIp
            self.chargebeeEventActions = chargebeeEventActions
            self.chargebeeEventEmail = chargebeeEventEmail
            self.chargebeeEventWebhook = chargebeeEventWebhook
            self.chargebeeBusinessEntityId = chargebeeBusinessEntityId
        }
    }
}

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.Create.Action {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.Create.EntitlementOverrides.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.Create.EntitlementOverrides {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case planPrice = "plan_price"
        case addonPrice = "addon_price"
        case charge
    }
}

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.Create {
    public enum Action: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case upsert
        case remove
    }
}

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.Create {
    @Form(keys: .snake)
    public struct EntitlementOverrides: Hashable, Sendable, Form.Coded {
        public var featureId: [String]
        public var entityId: [String]?
        public var entityType: [ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.Create.EntitlementOverrides.EntityType]?
        public var value: [String]?
        public var expiresAt: [Int64]?
        public var effectiveFrom: [Int64]?
        public var isEnabled: [Bool]?

        public init(
            featureId: [String],
            entityId: [String]? = nil,
            entityType: [ChargebeeContracts1.Subscriptions.EntitlementOverrides.Request.Create.EntitlementOverrides.EntityType]? = nil,
            value: [String]? = nil,
            expiresAt: [Int64]? = nil,
            effectiveFrom: [Int64]? = nil,
            isEnabled: [Bool]? = nil
        ) {
            self.featureId = featureId
            self.entityId = entityId
            self.entityType = entityType
            self.value = value
            self.expiresAt = expiresAt
            self.effectiveFrom = effectiveFrom
            self.isEnabled = isEnabled
        }
    }
}

extension ChargebeeContracts1.Subscriptions.EntitlementOverrides.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entitlementOverride: Chargebee.EntitlementOverride

        public init(entitlementOverride: Chargebee.EntitlementOverride) {
            self.entitlementOverride = entitlementOverride
        }
    }
}
