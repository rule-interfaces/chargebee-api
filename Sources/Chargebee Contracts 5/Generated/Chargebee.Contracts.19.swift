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
    public struct Ramps: Ramps.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts5.Exports.Ramps.Request.CreateHeaders,
                _ request: ChargebeeContracts5.Exports.Ramps.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Ramps.Reply.Create
        }
    }
}

extension ChargebeeContracts5.Exports.Ramps: HTTP.Interface {}

extension ChargebeeContracts5.Exports.Ramps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/exports/ramps"
        HTTP.Header.record(ChargebeeContracts5.Exports.Ramps.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts5.Exports.Ramps.Request.Create.self)
    }
}

extension ChargebeeContracts5.Exports.Ramps {
    public enum Request {}
}

extension ChargebeeContracts5.Exports.Ramps.Request {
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

extension ChargebeeContracts5.Exports.Ramps.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var exportType: ChargebeeContracts5.Exports.Ramps.Request.Create.ExportType?
        public var ramp: ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp?

        public init(exportType: ChargebeeContracts5.Exports.Ramps.Request.Create.ExportType? = nil, ramp: ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp? = nil) {
            self.exportType = exportType
            self.ramp = ramp
        }
    }
}

extension ChargebeeContracts5.Exports.Ramps {
    public enum Reply {}
}

extension ChargebeeContracts5.Exports.Ramps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var export: Chargebee.Export

        public init(export: Chargebee.Export) {
            self.export = export
        }
    }
}

extension ChargebeeContracts5.Exports.Ramps.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Ramps.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Ramps.Request.Create.ExportType {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case scheduled
        case succeeded
        case failed
        case draft
    }
}

extension ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case scheduled
        case succeeded
        case failed
        case draft
    }
}

extension ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `in`: ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp.Status.In?
        public var `is`: ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp.Status.Is?

        public init(in: ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp.Status.In? = nil, is: ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp.Status.Is? = nil) {
            self.`in` = `in`
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp {
    @Form(keys: .snake)
    public struct SubscriptionId: Hashable, Sendable, Form.Coded {
        public var `in`: String?
        public var `is`: String?

        public init(in: String? = nil, is: String? = nil) {
            self.`in` = `in`
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp {
    @Form(keys: .snake)
    public struct EffectiveFrom: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var on: String?
        public var between: String?

        public init(after: String? = nil, before: String? = nil, on: String? = nil, between: String? = nil) {
            self.after = after
            self.before = before
            self.on = on
            self.between = between
        }
    }
}

extension ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp {
    @Form(keys: .snake)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var on: String?
        public var between: String?

        public init(after: String? = nil, before: String? = nil, on: String? = nil, between: String? = nil) {
            self.after = after
            self.before = before
            self.on = on
            self.between = between
        }
    }
}

extension ChargebeeContracts5.Exports.Ramps.Request.Create {
    public enum ExportType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case data
        case importFriendlyData = "import_friendly_data"
    }
}

extension ChargebeeContracts5.Exports.Ramps.Request.Create {
    @Form(keys: .snake)
    public struct Ramp: Hashable, Sendable, Form.Coded {
        public var status: ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp.Status?
        public var subscriptionId: ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp.SubscriptionId?
        public var effectiveFrom: ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp.EffectiveFrom?
        public var updatedAt: ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp.UpdatedAt?

        public init(
            status: ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp.Status? = nil,
            subscriptionId: ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp.SubscriptionId? = nil,
            effectiveFrom: ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp.EffectiveFrom? = nil,
            updatedAt: ChargebeeContracts5.Exports.Ramps.Request.Create.Ramp.UpdatedAt? = nil
        ) {
            self.status = status
            self.subscriptionId = subscriptionId
            self.effectiveFrom = effectiveFrom
            self.updatedAt = updatedAt
        }
    }
}
