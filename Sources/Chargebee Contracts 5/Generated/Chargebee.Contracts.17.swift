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
    public struct AttachedItems: AttachedItems.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts5.Exports.AttachedItems.Request.CreateHeaders,
                _ request: ChargebeeContracts5.Exports.AttachedItems.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.AttachedItems.Reply.Create
        }
    }
}

extension ChargebeeContracts5.Exports.AttachedItems: HTTP.Interface {}

extension ChargebeeContracts5.Exports.AttachedItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/exports/attached_items"
        HTTP.Header.record(ChargebeeContracts5.Exports.AttachedItems.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts5.Exports.AttachedItems.Request.Create.self)
    }
}

extension ChargebeeContracts5.Exports.AttachedItems {
    public enum Request {}
}

extension ChargebeeContracts5.Exports.AttachedItems.Request {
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

extension ChargebeeContracts5.Exports.AttachedItems.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var itemType: ChargebeeContracts5.Exports.AttachedItems.Request.Create.ItemType?
        public var attachedItem: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem?

        public init(itemType: ChargebeeContracts5.Exports.AttachedItems.Request.Create.ItemType? = nil, attachedItem: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem? = nil) {
            self.itemType = itemType
            self.attachedItem = attachedItem
        }
    }
}

extension ChargebeeContracts5.Exports.AttachedItems {
    public enum Reply {}
}

extension ChargebeeContracts5.Exports.AttachedItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var export: Chargebee.Export

        public init(export: Chargebee.Export) {
            self.export = export
        }
    }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.AttachedItems.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.ItemType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.ItemType.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.ItemType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.ItemType.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.ItemType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.ItemType {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.ItemType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.ItemType {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.TypeValue.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.TypeValue.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.TypeValue.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.TypeValue.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.TypeValue {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case recommended
        case mandatory
        case optional
    }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.TypeValue {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case recommended
        case mandatory
        case optional
    }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.TypeValue {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case recommended
        case mandatory
        case optional
    }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.TypeValue {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case recommended
        case mandatory
        case optional
    }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ChargeOnEvent.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ChargeOnEvent.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ChargeOnEvent.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ChargeOnEvent.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ChargeOnEvent {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
        case onDemand = "on_demand"
    }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ChargeOnEvent {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
        case onDemand = "on_demand"
    }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ChargeOnEvent {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
        case onDemand = "on_demand"
    }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ChargeOnEvent {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
        case onDemand = "on_demand"
    }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem {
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

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem {
    @Form(keys: .snake)
    public struct ItemId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem {
    @Form(keys: .snake)
    public struct TypeValue: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.TypeValue.Is?
        public var isNot: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.TypeValue.IsNot?
        public var `in`: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.TypeValue.In?
        public var notIn: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.TypeValue.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.TypeValue.Is? = nil,
            isNot: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.TypeValue.IsNot? = nil,
            in: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.TypeValue.In? = nil,
            notIn: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.TypeValue.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem {
    @Form(keys: .snake)
    public struct ChargeOnEvent: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ChargeOnEvent.Is?
        public var isNot: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ChargeOnEvent.IsNot?
        public var `in`: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ChargeOnEvent.In?
        public var notIn: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ChargeOnEvent.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ChargeOnEvent.Is? = nil,
            isNot: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ChargeOnEvent.IsNot? = nil,
            in: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ChargeOnEvent.In? = nil,
            notIn: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ChargeOnEvent.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem {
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

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem {
    @Form(keys: .snake)
    public struct ParentItemId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create {
    @Form(keys: .snake)
    public struct ItemType: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.AttachedItems.Request.Create.ItemType.Is?
        public var isNot: ChargebeeContracts5.Exports.AttachedItems.Request.Create.ItemType.IsNot?
        public var `in`: ChargebeeContracts5.Exports.AttachedItems.Request.Create.ItemType.In?
        public var notIn: ChargebeeContracts5.Exports.AttachedItems.Request.Create.ItemType.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.AttachedItems.Request.Create.ItemType.Is? = nil,
            isNot: ChargebeeContracts5.Exports.AttachedItems.Request.Create.ItemType.IsNot? = nil,
            in: ChargebeeContracts5.Exports.AttachedItems.Request.Create.ItemType.In? = nil,
            notIn: ChargebeeContracts5.Exports.AttachedItems.Request.Create.ItemType.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.AttachedItems.Request.Create {
    @Form(keys: .snake)
    public struct AttachedItem: Hashable, Sendable, Form.Coded {
        public var id: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.Id?
        public var itemId: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ItemId?
        public var type: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.TypeValue?
        public var chargeOnEvent: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ChargeOnEvent?
        public var updatedAt: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.UpdatedAt?
        public var parentItemId: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ParentItemId?

        public init(
            id: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.Id? = nil,
            itemId: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ItemId? = nil,
            type: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.TypeValue? = nil,
            chargeOnEvent: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ChargeOnEvent? = nil,
            updatedAt: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.UpdatedAt? = nil,
            parentItemId: ChargebeeContracts5.Exports.AttachedItems.Request.Create.AttachedItem.ParentItemId? = nil
        ) {
            self.id = id
            self.itemId = itemId
            self.type = type
            self.chargeOnEvent = chargeOnEvent
            self.updatedAt = updatedAt
            self.parentItemId = parentItemId
        }
    }
}
