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

extension ChargebeeContracts6.Items {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AttachedItems: AttachedItems.Interface, Sendable {
        public protocol Interface {
            func list(
                itemId: String,
                _ query: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery,
                _ headers: ChargebeeContracts6.Items.AttachedItems.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.AttachedItems.Reply.List
            func create(
                itemId: String,
                _ headers: ChargebeeContracts6.Items.AttachedItems.Request.CreateHeaders,
                _ request: ChargebeeContracts6.Items.AttachedItems.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts6.Items.AttachedItems.Reply.Create
        }
    }
}

extension ChargebeeContracts6.Items.AttachedItems: HTTP.Interface {}

extension ChargebeeContracts6.Items.AttachedItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/items"
        \.itemId
        "attached_items"
        HTTP.Query.form(ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts6.Items.AttachedItems.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/items"
        \.itemId
        "attached_items"
        HTTP.Header.record(ChargebeeContracts6.Items.AttachedItems.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts6.Items.AttachedItems.Request.Create.self)
    }
}

extension ChargebeeContracts6.Items.AttachedItems {
    public enum Request {}
}

extension ChargebeeContracts6.Items.AttachedItems.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var id: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.Id?
        public var itemId: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemId?
        public var type: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.TypeValue?
        public var itemType: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemType?
        public var chargeOnEvent: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ChargeOnEvent?
        public var updatedAt: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.UpdatedAt?

        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            id: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.Id? = nil,
            itemId: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemId? = nil,
            type: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.TypeValue? = nil,
            itemType: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemType? = nil,
            chargeOnEvent: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ChargeOnEvent? = nil,
            updatedAt: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.UpdatedAt? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.id = id
            self.itemId = itemId
            self.type = type
            self.itemType = itemType
            self.chargeOnEvent = chargeOnEvent
            self.updatedAt = updatedAt
        }
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Request {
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

extension ChargebeeContracts6.Items.AttachedItems.Request {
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

extension ChargebeeContracts6.Items.AttachedItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var itemId: String
        public var type: ChargebeeContracts6.Items.AttachedItems.Request.Create.TypeValue?
        public var billingCycles: Int32?
        public var quantity: Int32?
        public var quantityInDecimal: String?
        public var chargeOnEvent: ChargebeeContracts6.Items.AttachedItems.Request.Create.ChargeOnEvent?
        public var chargeOnce: Bool?
        public var businessEntityId: String?

        public init(
            itemId: String,
            type: ChargebeeContracts6.Items.AttachedItems.Request.Create.TypeValue? = nil,
            billingCycles: Int32? = nil,
            quantity: Int32? = nil,
            quantityInDecimal: String? = nil,
            chargeOnEvent: ChargebeeContracts6.Items.AttachedItems.Request.Create.ChargeOnEvent? = nil,
            chargeOnce: Bool? = nil,
            businessEntityId: String? = nil
        ) {
            self.itemId = itemId
            self.type = type
            self.billingCycles = billingCycles
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.chargeOnEvent = chargeOnEvent
            self.chargeOnce = chargeOnce
            self.businessEntityId = businessEntityId
        }
    }
}

extension ChargebeeContracts6.Items.AttachedItems {
    public enum Reply {}
}

extension ChargebeeContracts6.Items.AttachedItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts6.Items.AttachedItems.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts6.Items.AttachedItems.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var attachedItem: Chargebee.AttachedItem

        public init(attachedItem: Chargebee.AttachedItem) {
            self.attachedItem = attachedItem
        }
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.TypeValue.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.TypeValue.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.TypeValue.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.TypeValue.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.TypeValue {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case recommended
        case mandatory
        case optional
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.TypeValue {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case recommended
        case mandatory
        case optional
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.TypeValue {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case recommended
        case mandatory
        case optional
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.TypeValue {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case recommended
        case mandatory
        case optional
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemType.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemType.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemType {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemType {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
        case charge
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ChargeOnEvent.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ChargeOnEvent.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ChargeOnEvent.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ChargeOnEvent.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ChargeOnEvent {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
        case onDemand = "on_demand"
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ChargeOnEvent {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
        case onDemand = "on_demand"
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ChargeOnEvent {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
        case onDemand = "on_demand"
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ChargeOnEvent {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
        case onDemand = "on_demand"
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery {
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

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery {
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

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery {
    @Form(keys: .snake)
    public struct TypeValue: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.TypeValue.Is?
        public var isNot: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.TypeValue.IsNot?
        public var `in`: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.TypeValue.In?
        public var notIn: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.TypeValue.NotIn?

        public init(
            is: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.TypeValue.Is? = nil,
            isNot: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.TypeValue.IsNot? = nil,
            in: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.TypeValue.In? = nil,
            notIn: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.TypeValue.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery {
    @Form(keys: .snake)
    public struct ItemType: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemType.Is?
        public var isNot: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemType.IsNot?
        public var `in`: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemType.In?
        public var notIn: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemType.NotIn?

        public init(
            is: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemType.Is? = nil,
            isNot: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemType.IsNot? = nil,
            in: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemType.In? = nil,
            notIn: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ItemType.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery {
    @Form(keys: .snake)
    public struct ChargeOnEvent: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ChargeOnEvent.Is?
        public var isNot: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ChargeOnEvent.IsNot?
        public var `in`: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ChargeOnEvent.In?
        public var notIn: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ChargeOnEvent.NotIn?

        public init(
            is: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ChargeOnEvent.Is? = nil,
            isNot: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ChargeOnEvent.IsNot? = nil,
            in: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ChargeOnEvent.In? = nil,
            notIn: ChargebeeContracts6.Items.AttachedItems.Request.ListQuery.ChargeOnEvent.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.ListQuery {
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

extension ChargebeeContracts6.Items.AttachedItems.Request.ListHeaders {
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

extension ChargebeeContracts6.Items.AttachedItems.Request.ListHeaders {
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

extension ChargebeeContracts6.Items.AttachedItems.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var attachedItem: Chargebee.AttachedItem

        public init(attachedItem: Chargebee.AttachedItem) {
            self.attachedItem = attachedItem
        }
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.CreateHeaders {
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

extension ChargebeeContracts6.Items.AttachedItems.Request.CreateHeaders {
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

extension ChargebeeContracts6.Items.AttachedItems.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.Create.ChargeOnEvent {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case recommended
        case mandatory
        case optional
    }
}

extension ChargebeeContracts6.Items.AttachedItems.Request.Create {
    public enum ChargeOnEvent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
        case onDemand = "on_demand"
    }
}
