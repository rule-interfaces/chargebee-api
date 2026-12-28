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

extension ChargebeeContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entitlements: Entitlements.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: ChargebeeContracts7.Entitlements.Request.ListQuery,
                _ headers: ChargebeeContracts7.Entitlements.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Entitlements.Reply.List
            func create(
                _ headers: ChargebeeContracts7.Entitlements.Request.CreateHeaders,
                _ request: ChargebeeContracts7.Entitlements.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Entitlements.Reply.Create
        }
    }
}

extension ChargebeeContracts7.Entitlements: HTTP.Interface {}

extension ChargebeeContracts7.Entitlements.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/entitlements"
        HTTP.Query.form(ChargebeeContracts7.Entitlements.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts7.Entitlements.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts7.Entitlements.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/entitlements"
        HTTP.Header.record(ChargebeeContracts7.Entitlements.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts7.Entitlements.Request.Create.self)
    }
}

extension ChargebeeContracts7.Entitlements {
    public enum Request {}
}

extension ChargebeeContracts7.Entitlements.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var featureId: ChargebeeContracts7.Entitlements.Request.ListQuery.FeatureId?
        public var entityType: ChargebeeContracts7.Entitlements.Request.ListQuery.EntityType?
        public var entityId: ChargebeeContracts7.Entitlements.Request.ListQuery.EntityId?

        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            featureId: ChargebeeContracts7.Entitlements.Request.ListQuery.FeatureId? = nil,
            entityType: ChargebeeContracts7.Entitlements.Request.ListQuery.EntityType? = nil,
            entityId: ChargebeeContracts7.Entitlements.Request.ListQuery.EntityId? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.featureId = featureId
            self.entityType = entityType
            self.entityId = entityId
        }
    }
}

extension ChargebeeContracts7.Entitlements.Request {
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

extension ChargebeeContracts7.Entitlements.Request {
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

extension ChargebeeContracts7.Entitlements.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var action: ChargebeeContracts7.Entitlements.Request.Create.Action
        public var changeReason: String?
        public var entitlements: ChargebeeContracts7.Entitlements.Request.Create.Entitlements?

        public init(action: ChargebeeContracts7.Entitlements.Request.Create.Action, changeReason: String? = nil, entitlements: ChargebeeContracts7.Entitlements.Request.Create.Entitlements? = nil) {
            self.action = action
            self.changeReason = changeReason
            self.entitlements = entitlements
        }
    }
}

extension ChargebeeContracts7.Entitlements {
    public enum Reply {}
}

extension ChargebeeContracts7.Entitlements.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts7.Entitlements.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts7.Entitlements.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts7.Entitlements.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts7.Entitlements.Reply.Create.List]

        public init(list: [ChargebeeContracts7.Entitlements.Reply.Create.List]) {
            self.list = list
        }
    }
}

extension ChargebeeContracts7.Entitlements.Request.ListQuery.EntityType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Entitlements.Request.ListQuery.EntityType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Entitlements.Request.ListQuery.EntityType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
        case planPrice = "plan_price"
        case addonPrice = "addon_price"
    }
}

extension ChargebeeContracts7.Entitlements.Request.ListQuery.EntityType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
        case planPrice = "plan_price"
        case addonPrice = "addon_price"
    }
}

extension ChargebeeContracts7.Entitlements.Request.ListQuery {
    @Form(keys: .snake)
    public struct FeatureId: Hashable, Sendable, Form.Coded {
        public var `in`: String?
        public var `is`: String?

        public init(in: String? = nil, is: String? = nil) {
            self.`in` = `in`
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts7.Entitlements.Request.ListQuery {
    @Form(keys: .snake)
    public struct EntityType: Hashable, Sendable, Form.Coded {
        public var `in`: ChargebeeContracts7.Entitlements.Request.ListQuery.EntityType.In?
        public var `is`: ChargebeeContracts7.Entitlements.Request.ListQuery.EntityType.Is?

        public init(in: ChargebeeContracts7.Entitlements.Request.ListQuery.EntityType.In? = nil, is: ChargebeeContracts7.Entitlements.Request.ListQuery.EntityType.Is? = nil) {
            self.`in` = `in`
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts7.Entitlements.Request.ListQuery {
    @Form(keys: .snake)
    public struct EntityId: Hashable, Sendable, Form.Coded {
        public var `in`: String?
        public var `is`: String?

        public init(in: String? = nil, is: String? = nil) {
            self.`in` = `in`
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts7.Entitlements.Request.ListHeaders {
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

extension ChargebeeContracts7.Entitlements.Request.ListHeaders {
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

extension ChargebeeContracts7.Entitlements.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var entitlement: Chargebee.Entitlement

        public init(entitlement: Chargebee.Entitlement) {
            self.entitlement = entitlement
        }
    }
}

extension ChargebeeContracts7.Entitlements.Request.CreateHeaders {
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

extension ChargebeeContracts7.Entitlements.Request.CreateHeaders {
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

extension ChargebeeContracts7.Entitlements.Request.Create.Action {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Entitlements.Request.Create.Entitlements.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Entitlements.Request.Create.Entitlements {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
        case planPrice = "plan_price"
        case addonPrice = "addon_price"
    }
}

extension ChargebeeContracts7.Entitlements.Request.Create {
    public enum Action: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case upsert
        case remove
    }
}

extension ChargebeeContracts7.Entitlements.Request.Create {
    @Form(keys: .snake)
    public struct Entitlements: Hashable, Sendable, Form.Coded {
        public var entityId: [String]
        public var featureId: [String]
        public var entityType: [ChargebeeContracts7.Entitlements.Request.Create.Entitlements.EntityType]?
        public var value: [String]?
        public var applyGrandfathering: [Bool]?

        public init(
            entityId: [String],
            featureId: [String],
            entityType: [ChargebeeContracts7.Entitlements.Request.Create.Entitlements.EntityType]? = nil,
            value: [String]? = nil,
            applyGrandfathering: [Bool]? = nil
        ) {
            self.entityId = entityId
            self.featureId = featureId
            self.entityType = entityType
            self.value = value
            self.applyGrandfathering = applyGrandfathering
        }
    }
}

extension ChargebeeContracts7.Entitlements.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var entitlement: Chargebee.Entitlement

        public init(entitlement: Chargebee.Entitlement) {
            self.entitlement = entitlement
        }
    }
}
