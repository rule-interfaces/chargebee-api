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

extension ChargebeeContracts5.Exports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entitlements: Entitlements.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts5.Exports.Entitlements.Request.CreateHeaders,
                _ request: ChargebeeContracts5.Exports.Entitlements.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Entitlements.Reply.Create
        }
    }
}

extension ChargebeeContracts5.Exports.Entitlements: HTTP.Interface {}

extension ChargebeeContracts5.Exports.Entitlements.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/exports/entitlements"
        HTTP.Header.record(ChargebeeContracts5.Exports.Entitlements.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts5.Exports.Entitlements.Request.Create.self)
    }
}

extension ChargebeeContracts5.Exports.Entitlements {
    public enum Request {}
}

extension ChargebeeContracts5.Exports.Entitlements.Request {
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

extension ChargebeeContracts5.Exports.Entitlements.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var entitlement: ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement?

        public init(entitlement: ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement? = nil) {
            self.entitlement = entitlement
        }
    }
}

extension ChargebeeContracts5.Exports.Entitlements {
    public enum Reply {}
}

extension ChargebeeContracts5.Exports.Entitlements.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var export: Chargebee.Export

        public init(export: Chargebee.Export) {
            self.export = export
        }
    }
}

extension ChargebeeContracts5.Exports.Entitlements.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Entitlements.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement.EntityType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement.EntityType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement.EntityType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
        case planPrice = "plan_price"
        case addonPrice = "addon_price"
    }
}

extension ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement.EntityType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
        case planPrice = "plan_price"
        case addonPrice = "addon_price"
    }
}

extension ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement {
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

extension ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement {
    @Form(keys: .snake)
    public struct EntityType: Hashable, Sendable, Form.Coded {
        public var `in`: ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement.EntityType.In?
        public var `is`: ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement.EntityType.Is?

        public init(
            in: ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement.EntityType.In? = nil,
            is: ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement.EntityType.Is? = nil
        ) {
            self.`in` = `in`
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement {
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

extension ChargebeeContracts5.Exports.Entitlements.Request.Create {
    @Form(keys: .snake)
    public struct Entitlement: Hashable, Sendable, Form.Coded {
        public var featureId: ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement.FeatureId?
        public var entityType: ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement.EntityType?
        public var entityId: ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement.EntityId?

        public init(
            featureId: ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement.FeatureId? = nil,
            entityType: ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement.EntityType? = nil,
            entityId: ChargebeeContracts5.Exports.Entitlements.Request.Create.Entitlement.EntityId? = nil
        ) {
            self.featureId = featureId
            self.entityType = entityType
            self.entityId = entityId
        }
    }
}
