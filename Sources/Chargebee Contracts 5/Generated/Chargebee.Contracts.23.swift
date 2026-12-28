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
    public struct PriceVariants: PriceVariants.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts5.Exports.PriceVariants.Request.CreateHeaders,
                _ request: ChargebeeContracts5.Exports.PriceVariants.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.PriceVariants.Reply.Create
        }
    }
}

extension ChargebeeContracts5.Exports.PriceVariants: HTTP.Interface {}

extension ChargebeeContracts5.Exports.PriceVariants.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/exports/price_variants"
        HTTP.Header.record(ChargebeeContracts5.Exports.PriceVariants.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts5.Exports.PriceVariants.Request.Create.self)
    }
}

extension ChargebeeContracts5.Exports.PriceVariants {
    public enum Request {}
}

extension ChargebeeContracts5.Exports.PriceVariants.Request {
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

extension ChargebeeContracts5.Exports.PriceVariants.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var businessEntityId: ChargebeeContracts5.Exports.PriceVariants.Request.Create.BusinessEntityId?
        public var includeSiteLevelResources: ChargebeeContracts5.Exports.PriceVariants.Request.Create.IncludeSiteLevelResources?
        public var priceVariant: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant?

        public init(
            businessEntityId: ChargebeeContracts5.Exports.PriceVariants.Request.Create.BusinessEntityId? = nil,
            includeSiteLevelResources: ChargebeeContracts5.Exports.PriceVariants.Request.Create.IncludeSiteLevelResources? = nil,
            priceVariant: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant? = nil
        ) {
            self.businessEntityId = businessEntityId
            self.includeSiteLevelResources = includeSiteLevelResources
            self.priceVariant = priceVariant
        }
    }
}

extension ChargebeeContracts5.Exports.PriceVariants {
    public enum Reply {}
}

extension ChargebeeContracts5.Exports.PriceVariants.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var export: Chargebee.Export

        public init(export: Chargebee.Export) {
            self.export = export
        }
    }
}

extension ChargebeeContracts5.Exports.PriceVariants.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.PriceVariants.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create.BusinessEntityId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create.BusinessEntityId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create.IncludeSiteLevelResources.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create.IncludeSiteLevelResources {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant {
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

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant {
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

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Status.Is?
        public var isNot: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Status.IsNot?
        public var `in`: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Status.In?
        public var notIn: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Status.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Status.Is? = nil,
            isNot: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Status.IsNot? = nil,
            in: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Status.In? = nil,
            notIn: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant {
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

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant {
    @Form(keys: .snake)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create {
    @Form(keys: .snake)
    public struct BusinessEntityId: Hashable, Sendable, Form.Coded {
        public var isPresent: ChargebeeContracts5.Exports.PriceVariants.Request.Create.BusinessEntityId.IsPresent?
        public var `is`: String?

        public init(isPresent: ChargebeeContracts5.Exports.PriceVariants.Request.Create.BusinessEntityId.IsPresent? = nil, is: String? = nil) {
            self.isPresent = isPresent
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create {
    @Form(keys: .snake)
    public struct IncludeSiteLevelResources: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.PriceVariants.Request.Create.IncludeSiteLevelResources.Is?

        public init(is: ChargebeeContracts5.Exports.PriceVariants.Request.Create.IncludeSiteLevelResources.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.PriceVariants.Request.Create {
    @Form(keys: .snake)
    public struct PriceVariant: Hashable, Sendable, Form.Coded {
        public var id: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Id?
        public var name: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Name?
        public var status: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Status?
        public var updatedAt: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.UpdatedAt?
        public var createdAt: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.CreatedAt?

        public init(
            id: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Id? = nil,
            name: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Name? = nil,
            status: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.Status? = nil,
            updatedAt: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.UpdatedAt? = nil,
            createdAt: ChargebeeContracts5.Exports.PriceVariants.Request.Create.PriceVariant.CreatedAt? = nil
        ) {
            self.id = id
            self.name = name
            self.status = status
            self.updatedAt = updatedAt
            self.createdAt = createdAt
        }
    }
}
