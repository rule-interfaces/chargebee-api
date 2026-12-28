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
    public struct Features: Features.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts5.Exports.Features.Request.CreateHeaders,
                _ request: ChargebeeContracts5.Exports.Features.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Features.Reply.Create
        }
    }
}

extension ChargebeeContracts5.Exports.Features: HTTP.Interface {}

extension ChargebeeContracts5.Exports.Features.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/exports/features"
        HTTP.Header.record(ChargebeeContracts5.Exports.Features.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts5.Exports.Features.Request.Create.self)
    }
}

extension ChargebeeContracts5.Exports.Features {
    public enum Request {}
}

extension ChargebeeContracts5.Exports.Features.Request {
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

extension ChargebeeContracts5.Exports.Features.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var feature: ChargebeeContracts5.Exports.Features.Request.Create.Feature?

        public init(feature: ChargebeeContracts5.Exports.Features.Request.Create.Feature? = nil) {
            self.feature = feature
        }
    }
}

extension ChargebeeContracts5.Exports.Features {
    public enum Reply {}
}

extension ChargebeeContracts5.Exports.Features.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var export: Chargebee.Export

        public init(export: Chargebee.Export) {
            self.export = export
        }
    }
}

extension ChargebeeContracts5.Exports.Features.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Features.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case draft
    }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case draft
    }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case draft
    }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case draft
    }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature.TypeValue.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature.TypeValue.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature.TypeValue.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature.TypeValue.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature.TypeValue {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `switch`
        case custom
        case quantity
        case range
    }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature.TypeValue {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `switch`
        case custom
        case quantity
        case range
    }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature.TypeValue {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `switch`
        case custom
        case quantity
        case range
    }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature.TypeValue {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `switch`
        case custom
        case quantity
        case range
    }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature.Metered.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature.Metered {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature {
    @Form(keys: .snake)
    public struct Name: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var `in`: String?
        public var notIn: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, in: String? = nil, notIn: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature {
    @Form(keys: .snake)
    public struct Id: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var `in`: String?
        public var notIn: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, in: String? = nil, notIn: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Features.Request.Create.Feature.Status.Is?
        public var isNot: ChargebeeContracts5.Exports.Features.Request.Create.Feature.Status.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Features.Request.Create.Feature.Status.In?
        public var notIn: ChargebeeContracts5.Exports.Features.Request.Create.Feature.Status.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Features.Request.Create.Feature.Status.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Features.Request.Create.Feature.Status.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Features.Request.Create.Feature.Status.In? = nil,
            notIn: ChargebeeContracts5.Exports.Features.Request.Create.Feature.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature {
    @Form(keys: .snake)
    public struct TypeValue: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Features.Request.Create.Feature.TypeValue.Is?
        public var isNot: ChargebeeContracts5.Exports.Features.Request.Create.Feature.TypeValue.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Features.Request.Create.Feature.TypeValue.In?
        public var notIn: ChargebeeContracts5.Exports.Features.Request.Create.Feature.TypeValue.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Features.Request.Create.Feature.TypeValue.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Features.Request.Create.Feature.TypeValue.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Features.Request.Create.Feature.TypeValue.In? = nil,
            notIn: ChargebeeContracts5.Exports.Features.Request.Create.Feature.TypeValue.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Features.Request.Create.Feature {
    @Form(keys: .snake)
    public struct Metered: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Features.Request.Create.Feature.Metered.Is?

        public init(is: ChargebeeContracts5.Exports.Features.Request.Create.Feature.Metered.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.Features.Request.Create {
    @Form(keys: .snake)
    public struct Feature: Hashable, Sendable, Form.Coded {
        public var name: ChargebeeContracts5.Exports.Features.Request.Create.Feature.Name?
        public var id: ChargebeeContracts5.Exports.Features.Request.Create.Feature.Id?
        public var status: ChargebeeContracts5.Exports.Features.Request.Create.Feature.Status?
        public var type: ChargebeeContracts5.Exports.Features.Request.Create.Feature.TypeValue?
        public var metered: ChargebeeContracts5.Exports.Features.Request.Create.Feature.Metered?

        public init(
            name: ChargebeeContracts5.Exports.Features.Request.Create.Feature.Name? = nil,
            id: ChargebeeContracts5.Exports.Features.Request.Create.Feature.Id? = nil,
            status: ChargebeeContracts5.Exports.Features.Request.Create.Feature.Status? = nil,
            type: ChargebeeContracts5.Exports.Features.Request.Create.Feature.TypeValue? = nil,
            metered: ChargebeeContracts5.Exports.Features.Request.Create.Feature.Metered? = nil
        ) {
            self.name = name
            self.id = id
            self.status = status
            self.type = type
            self.metered = metered
        }
    }
}
