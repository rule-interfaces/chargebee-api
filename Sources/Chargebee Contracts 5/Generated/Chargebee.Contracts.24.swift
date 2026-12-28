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
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts5.Exports.Items.Request.CreateHeaders,
                _ request: ChargebeeContracts5.Exports.Items.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Items.Reply.Create
        }
    }
}

extension ChargebeeContracts5.Exports.Items: HTTP.Interface {}

extension ChargebeeContracts5.Exports.Items.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/exports/items"
        HTTP.Header.record(ChargebeeContracts5.Exports.Items.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts5.Exports.Items.Request.Create.self)
    }
}

extension ChargebeeContracts5.Exports.Items {
    public enum Request {}
}

extension ChargebeeContracts5.Exports.Items.Request {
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

extension ChargebeeContracts5.Exports.Items.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var businessEntityId: ChargebeeContracts5.Exports.Items.Request.Create.BusinessEntityId?
        public var includeSiteLevelResources: ChargebeeContracts5.Exports.Items.Request.Create.IncludeSiteLevelResources?
        public var item: ChargebeeContracts5.Exports.Items.Request.Create.Item?

        @inline(never)
        public init(
            businessEntityId: ChargebeeContracts5.Exports.Items.Request.Create.BusinessEntityId? = nil,
            includeSiteLevelResources: ChargebeeContracts5.Exports.Items.Request.Create.IncludeSiteLevelResources? = nil,
            item: ChargebeeContracts5.Exports.Items.Request.Create.Item? = nil
        ) {
            self.businessEntityId = businessEntityId
            self.includeSiteLevelResources = includeSiteLevelResources
            self.item = item
        }
    }
}

extension ChargebeeContracts5.Exports.Items {
    public enum Reply {}
}

extension ChargebeeContracts5.Exports.Items.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var export: Chargebee.Export

        public init(export: Chargebee.Export) {
            self.export = export
        }
    }
}

extension ChargebeeContracts5.Exports.Items.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Items.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Items.Request.Create.BusinessEntityId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.BusinessEntityId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.IncludeSiteLevelResources.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.IncludeSiteLevelResources {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.TypeValue.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.TypeValue.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.TypeValue.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.TypeValue.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.TypeValue {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.TypeValue {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.TypeValue {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.TypeValue {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemApplicability.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemApplicability.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemApplicability.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemApplicability.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemApplicability {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case restricted
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemApplicability {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case restricted
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemApplicability {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case restricted
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemApplicability {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case restricted
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case deleted
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case deleted
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case deleted
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case deleted
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.IsGiftable.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.IsGiftable {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.EnabledForCheckout.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.EnabledForCheckout {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.EnabledInPortal.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.EnabledInPortal {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.Metered.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.Metered {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.UsageCalculation.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.UsageCalculation.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.UsageCalculation.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.UsageCalculation.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.UsageCalculation {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sumOfUsages = "sum_of_usages"
        case lastUsage = "last_usage"
        case maxUsage = "max_usage"
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.UsageCalculation {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sumOfUsages = "sum_of_usages"
        case lastUsage = "last_usage"
        case maxUsage = "max_usage"
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.UsageCalculation {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sumOfUsages = "sum_of_usages"
        case lastUsage = "last_usage"
        case maxUsage = "max_usage"
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.UsageCalculation {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case sumOfUsages = "sum_of_usages"
        case lastUsage = "last_usage"
        case maxUsage = "max_usage"
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.Channel.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.Channel.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.Channel.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.Channel.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.Channel {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.Channel {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.Channel {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item.Channel {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item {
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

extension ChargebeeContracts5.Exports.Items.Request.Create.Item {
    @Form(keys: .snake)
    public struct ItemFamilyId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.Items.Request.Create.Item {
    @Form(keys: .snake)
    public struct TypeValue: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Items.Request.Create.Item.TypeValue.Is?
        public var isNot: ChargebeeContracts5.Exports.Items.Request.Create.Item.TypeValue.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Items.Request.Create.Item.TypeValue.In?
        public var notIn: ChargebeeContracts5.Exports.Items.Request.Create.Item.TypeValue.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Items.Request.Create.Item.TypeValue.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Items.Request.Create.Item.TypeValue.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Items.Request.Create.Item.TypeValue.In? = nil,
            notIn: ChargebeeContracts5.Exports.Items.Request.Create.Item.TypeValue.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item {
    @Form(keys: .snake)
    public struct Name: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
        }
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item {
    @Form(keys: .snake)
    public struct ItemApplicability: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemApplicability.Is?
        public var isNot: ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemApplicability.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemApplicability.In?
        public var notIn: ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemApplicability.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemApplicability.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemApplicability.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemApplicability.In? = nil,
            notIn: ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemApplicability.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Items.Request.Create.Item.Status.Is?
        public var isNot: ChargebeeContracts5.Exports.Items.Request.Create.Item.Status.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Items.Request.Create.Item.Status.In?
        public var notIn: ChargebeeContracts5.Exports.Items.Request.Create.Item.Status.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Items.Request.Create.Item.Status.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Items.Request.Create.Item.Status.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Items.Request.Create.Item.Status.In? = nil,
            notIn: ChargebeeContracts5.Exports.Items.Request.Create.Item.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item {
    @Form(keys: .snake)
    public struct IsGiftable: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Items.Request.Create.Item.IsGiftable.Is?

        public init(is: ChargebeeContracts5.Exports.Items.Request.Create.Item.IsGiftable.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item {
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

extension ChargebeeContracts5.Exports.Items.Request.Create.Item {
    @Form(keys: .snake)
    public struct EnabledForCheckout: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Items.Request.Create.Item.EnabledForCheckout.Is?

        public init(is: ChargebeeContracts5.Exports.Items.Request.Create.Item.EnabledForCheckout.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item {
    @Form(keys: .snake)
    public struct EnabledInPortal: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Items.Request.Create.Item.EnabledInPortal.Is?

        public init(is: ChargebeeContracts5.Exports.Items.Request.Create.Item.EnabledInPortal.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item {
    @Form(keys: .snake)
    public struct Metered: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Items.Request.Create.Item.Metered.Is?

        public init(is: ChargebeeContracts5.Exports.Items.Request.Create.Item.Metered.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item {
    @Form(keys: .snake)
    public struct UsageCalculation: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Items.Request.Create.Item.UsageCalculation.Is?
        public var isNot: ChargebeeContracts5.Exports.Items.Request.Create.Item.UsageCalculation.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Items.Request.Create.Item.UsageCalculation.In?
        public var notIn: ChargebeeContracts5.Exports.Items.Request.Create.Item.UsageCalculation.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Items.Request.Create.Item.UsageCalculation.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Items.Request.Create.Item.UsageCalculation.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Items.Request.Create.Item.UsageCalculation.In? = nil,
            notIn: ChargebeeContracts5.Exports.Items.Request.Create.Item.UsageCalculation.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create.Item {
    @Form(keys: .snake)
    public struct Channel: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Items.Request.Create.Item.Channel.Is?
        public var isNot: ChargebeeContracts5.Exports.Items.Request.Create.Item.Channel.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Items.Request.Create.Item.Channel.In?
        public var notIn: ChargebeeContracts5.Exports.Items.Request.Create.Item.Channel.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Items.Request.Create.Item.Channel.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Items.Request.Create.Item.Channel.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Items.Request.Create.Item.Channel.In? = nil,
            notIn: ChargebeeContracts5.Exports.Items.Request.Create.Item.Channel.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create {
    @Form(keys: .snake)
    public struct BusinessEntityId: Hashable, Sendable, Form.Coded {
        public var isPresent: ChargebeeContracts5.Exports.Items.Request.Create.BusinessEntityId.IsPresent?
        public var `is`: String?

        public init(isPresent: ChargebeeContracts5.Exports.Items.Request.Create.BusinessEntityId.IsPresent? = nil, is: String? = nil) {
            self.isPresent = isPresent
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create {
    @Form(keys: .snake)
    public struct IncludeSiteLevelResources: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Items.Request.Create.IncludeSiteLevelResources.Is?

        public init(is: ChargebeeContracts5.Exports.Items.Request.Create.IncludeSiteLevelResources.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.Items.Request.Create {
    @Form(keys: .snake)
    public struct Item: Hashable, Sendable, Form.Coded {
        public var id: ChargebeeContracts5.Exports.Items.Request.Create.Item.Id?
        public var itemFamilyId: ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemFamilyId?
        public var type: ChargebeeContracts5.Exports.Items.Request.Create.Item.TypeValue?
        public var name: ChargebeeContracts5.Exports.Items.Request.Create.Item.Name?
        public var itemApplicability: ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemApplicability?
        public var status: ChargebeeContracts5.Exports.Items.Request.Create.Item.Status?
        public var isGiftable: ChargebeeContracts5.Exports.Items.Request.Create.Item.IsGiftable?
        public var updatedAt: ChargebeeContracts5.Exports.Items.Request.Create.Item.UpdatedAt?
        public var enabledForCheckout: ChargebeeContracts5.Exports.Items.Request.Create.Item.EnabledForCheckout?
        public var enabledInPortal: ChargebeeContracts5.Exports.Items.Request.Create.Item.EnabledInPortal?
        public var metered: ChargebeeContracts5.Exports.Items.Request.Create.Item.Metered?
        public var usageCalculation: ChargebeeContracts5.Exports.Items.Request.Create.Item.UsageCalculation?
        public var channel: ChargebeeContracts5.Exports.Items.Request.Create.Item.Channel?

        @inline(never)
        public init(
            id: ChargebeeContracts5.Exports.Items.Request.Create.Item.Id? = nil,
            itemFamilyId: ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemFamilyId? = nil,
            type: ChargebeeContracts5.Exports.Items.Request.Create.Item.TypeValue? = nil,
            name: ChargebeeContracts5.Exports.Items.Request.Create.Item.Name? = nil,
            itemApplicability: ChargebeeContracts5.Exports.Items.Request.Create.Item.ItemApplicability? = nil,
            status: ChargebeeContracts5.Exports.Items.Request.Create.Item.Status? = nil,
            isGiftable: ChargebeeContracts5.Exports.Items.Request.Create.Item.IsGiftable? = nil,
            updatedAt: ChargebeeContracts5.Exports.Items.Request.Create.Item.UpdatedAt? = nil,
            enabledForCheckout: ChargebeeContracts5.Exports.Items.Request.Create.Item.EnabledForCheckout? = nil,
            enabledInPortal: ChargebeeContracts5.Exports.Items.Request.Create.Item.EnabledInPortal? = nil,
            metered: ChargebeeContracts5.Exports.Items.Request.Create.Item.Metered? = nil,
            usageCalculation: ChargebeeContracts5.Exports.Items.Request.Create.Item.UsageCalculation? = nil,
            channel: ChargebeeContracts5.Exports.Items.Request.Create.Item.Channel? = nil
        ) {
            self.id = id
            self.itemFamilyId = itemFamilyId
            self.type = type
            self.name = name
            self.itemApplicability = itemApplicability
            self.status = status
            self.isGiftable = isGiftable
            self.updatedAt = updatedAt
            self.enabledForCheckout = enabledForCheckout
            self.enabledInPortal = enabledInPortal
            self.metered = metered
            self.usageCalculation = usageCalculation
            self.channel = channel
        }
    }
}
