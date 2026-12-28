public import Chargebee_Types
public import Chargebee_Types_2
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
    public struct OmnichannelSubscriptions: OmnichannelSubscriptions.Interface, Sendable {
        public protocol Interface {
            var omnichannelTransactions: ChargebeeContracts7.OmnichannelSubscriptions.OmnichannelTransactions { get }
            func move(
                omnichannelSubscriptionId: String,
                _ headers: ChargebeeContracts7.OmnichannelSubscriptions.Request.MoveHeaders,
                _ request: ChargebeeContracts7.OmnichannelSubscriptions.Request.Move
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OmnichannelSubscriptions.Reply.Move
            func get(
                omnichannelSubscriptionId: String,
                _ headers: ChargebeeContracts7.OmnichannelSubscriptions.Request.GetHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OmnichannelSubscriptions.Reply.Get
            func list(
                _ query: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery,
                _ headers: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.OmnichannelSubscriptions.Reply.List
        }
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions: HTTP.Interface {}

extension ChargebeeContracts7.OmnichannelSubscriptions.Move: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/omnichannel_subscriptions"
        \.omnichannelSubscriptionId
        "move"
        HTTP.Header.record(ChargebeeContracts7.OmnichannelSubscriptions.Request.MoveHeaders.self)
        HTTP.Body.form(ChargebeeContracts7.OmnichannelSubscriptions.Request.Move.self)
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/omnichannel_subscriptions"
        \.omnichannelSubscriptionId
        HTTP.Header.record(ChargebeeContracts7.OmnichannelSubscriptions.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/omnichannel_subscriptions"
        HTTP.Query.form(ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts7.OmnichannelSubscriptions.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions {
    public enum Request {}
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request {
    public struct MoveHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts7.OmnichannelSubscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Move: Hashable, Sendable, Form.Coded {
        public var toCustomerId: String

        public init(toCustomerId: String) {
            self.toCustomerId = toCustomerId
        }
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts7.OmnichannelSubscriptions.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var source: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Source?
        public var customerId: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.CustomerId?
        public var id: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Id?
        public var idAtSource: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.IdAtSource?
        public var updatedAt: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.UpdatedAt?
        public var purchasedAt: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.PurchasedAt?
        public var sortBy: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.SortBy?
        public var omnichannelSubscriptionItem: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem?

        @inline(never)
        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            source: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Source? = nil,
            customerId: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.CustomerId? = nil,
            id: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Id? = nil,
            idAtSource: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.IdAtSource? = nil,
            updatedAt: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.UpdatedAt? = nil,
            purchasedAt: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.PurchasedAt? = nil,
            sortBy: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.SortBy? = nil,
            omnichannelSubscriptionItem: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.source = source
            self.customerId = customerId
            self.id = id
            self.idAtSource = idAtSource
            self.updatedAt = updatedAt
            self.purchasedAt = purchasedAt
            self.sortBy = sortBy
            self.omnichannelSubscriptionItem = omnichannelSubscriptionItem
        }
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request {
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

extension ChargebeeContracts7.OmnichannelSubscriptions {
    public enum Reply {}
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Move: Hashable, Sendable, JSON.Coded {
        public var omnichannelSubscription: Chargebee.OmnichannelSubscription

        public init(omnichannelSubscription: Chargebee.OmnichannelSubscription) {
            self.omnichannelSubscription = omnichannelSubscription
        }
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var omnichannelSubscription: Chargebee.OmnichannelSubscription

        public init(omnichannelSubscription: Chargebee.OmnichannelSubscription) {
            self.omnichannelSubscription = omnichannelSubscription
        }
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts7.OmnichannelSubscriptions.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts7.OmnichannelSubscriptions.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.MoveHeaders {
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

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.MoveHeaders {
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

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.GetHeaders {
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

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.GetHeaders {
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

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Source.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Source.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Source.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Source.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Source {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case appleAppStore = "apple_app_store"
        case googlePlayStore = "google_play_store"
        case roku
        case amazonAppStore = "amazon_app_store"
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Source {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case appleAppStore = "apple_app_store"
        case googlePlayStore = "google_play_store"
        case roku
        case amazonAppStore = "amazon_app_store"
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Source {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case appleAppStore = "apple_app_store"
        case googlePlayStore = "google_play_store"
        case roku
        case amazonAppStore = "amazon_app_store"
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Source {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case appleAppStore = "apple_app_store"
        case googlePlayStore = "google_play_store"
        case roku
        case amazonAppStore = "amazon_app_store"
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.SortBy.Asc {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.SortBy.Desc {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.SortBy {
    public enum Asc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.SortBy {
    public enum Desc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case expired
        case cancelled
        case inDunning = "in_dunning"
        case inGracePeriod = "in_grace_period"
        case paused
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case expired
        case cancelled
        case inDunning = "in_dunning"
        case inGracePeriod = "in_grace_period"
        case paused
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case expired
        case cancelled
        case inDunning = "in_dunning"
        case inGracePeriod = "in_grace_period"
        case paused
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case expired
        case cancelled
        case inDunning = "in_dunning"
        case inGracePeriod = "in_grace_period"
        case paused
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.Status.Is?
        public var isNot: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.Status.IsNot?
        public var `in`: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.Status.In?
        public var notIn: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.Status.NotIn?

        public init(
            is: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.Status.Is? = nil,
            isNot: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.Status.IsNot? = nil,
            in: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.Status.In? = nil,
            notIn: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem {
    @Form(keys: .snake)
    public struct ItemIdAtSource: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct Source: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Source.Is?
        public var isNot: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Source.IsNot?
        public var `in`: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Source.In?
        public var notIn: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Source.NotIn?

        public init(
            is: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Source.Is? = nil,
            isNot: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Source.IsNot? = nil,
            in: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Source.In? = nil,
            notIn: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.Source.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct CustomerId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery {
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

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct IdAtSource: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var on: String?
        public var between: String?

        public init(before: String? = nil, after: String? = nil, on: String? = nil, between: String? = nil) {
            self.before = before
            self.after = after
            self.on = on
            self.between = between
        }
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct PurchasedAt: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var on: String?
        public var between: String?

        public init(before: String? = nil, after: String? = nil, on: String? = nil, between: String? = nil) {
            self.before = before
            self.after = after
            self.on = on
            self.between = between
        }
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct SortBy: Hashable, Sendable, Form.Coded {
        public var asc: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.SortBy.Asc?
        public var desc: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.SortBy.Desc?
        @Remaining
        public var additional: [String: String]

        public init(
            asc: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.SortBy.Asc? = nil,
            desc: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.SortBy.Desc? = nil,
            additional: [String: String] = [:]
        ) {
            self.asc = asc
            self.desc = desc
            self.additional = additional
        }
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery {
    @Form(keys: .snake)
    public struct OmnichannelSubscriptionItem: Hashable, Sendable, Form.Coded {
        public var status: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.Status?
        public var itemIdAtSource: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.ItemIdAtSource?

        public init(
            status: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.Status? = nil,
            itemIdAtSource: ChargebeeContracts7.OmnichannelSubscriptions.Request.ListQuery.OmnichannelSubscriptionItem.ItemIdAtSource? = nil
        ) {
            self.status = status
            self.itemIdAtSource = itemIdAtSource
        }
    }
}

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListHeaders {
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

extension ChargebeeContracts7.OmnichannelSubscriptions.Request.ListHeaders {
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

extension ChargebeeContracts7.OmnichannelSubscriptions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var omnichannelSubscription: Chargebee.OmnichannelSubscription

        public init(omnichannelSubscription: Chargebee.OmnichannelSubscription) {
            self.omnichannelSubscription = omnichannelSubscription
        }
    }
}
