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
    public struct Ramps: Ramps.Interface, Sendable {
        public protocol Interface {
            func get(rampId: String, _ headers: ChargebeeContracts7.Ramps.Request.GetHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts7.Ramps.Reply.Get
            func list(
                _ query: ChargebeeContracts7.Ramps.Request.ListQuery,
                _ headers: ChargebeeContracts7.Ramps.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Ramps.Reply.List
            func update(
                rampId: String,
                _ headers: ChargebeeContracts7.Ramps.Request.UpdateHeaders,
                _ request: ChargebeeContracts7.Ramps.Request.Update
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Ramps.Reply.Update
            func delete(rampId: String, _ headers: ChargebeeContracts7.Ramps.Request.DeleteHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts7.Ramps.Reply.Delete
        }
    }
}

extension ChargebeeContracts7.Ramps: HTTP.Interface {}

extension ChargebeeContracts7.Ramps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/ramps"
        \.rampId
        HTTP.Header.record(ChargebeeContracts7.Ramps.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts7.Ramps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/ramps"
        HTTP.Query.form(ChargebeeContracts7.Ramps.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts7.Ramps.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts7.Ramps.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/ramps"
        \.rampId
        "update"
        HTTP.Header.record(ChargebeeContracts7.Ramps.Request.UpdateHeaders.self)
        HTTP.Body.form(ChargebeeContracts7.Ramps.Request.Update.self)
    }
}

extension ChargebeeContracts7.Ramps.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/ramps"
        \.rampId
        "delete"
        HTTP.Header.record(ChargebeeContracts7.Ramps.Request.DeleteHeaders.self)
    }
}

extension ChargebeeContracts7.Ramps {
    public enum Request {}
}

extension ChargebeeContracts7.Ramps.Request {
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

extension ChargebeeContracts7.Ramps.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var subscriptionId: ChargebeeContracts7.Ramps.Request.ListQuery.SubscriptionId
        public var limit: Int32?
        public var offset: String?
        public var includeDeleted: Bool?
        public var status: ChargebeeContracts7.Ramps.Request.ListQuery.Status?
        public var effectiveFrom: ChargebeeContracts7.Ramps.Request.ListQuery.EffectiveFrom?
        public var updatedAt: ChargebeeContracts7.Ramps.Request.ListQuery.UpdatedAt?
        public var sortBy: ChargebeeContracts7.Ramps.Request.ListQuery.SortBy?

        public init(
            subscriptionId: ChargebeeContracts7.Ramps.Request.ListQuery.SubscriptionId,
            limit: Int32? = nil,
            offset: String? = nil,
            includeDeleted: Bool? = nil,
            status: ChargebeeContracts7.Ramps.Request.ListQuery.Status? = nil,
            effectiveFrom: ChargebeeContracts7.Ramps.Request.ListQuery.EffectiveFrom? = nil,
            updatedAt: ChargebeeContracts7.Ramps.Request.ListQuery.UpdatedAt? = nil,
            sortBy: ChargebeeContracts7.Ramps.Request.ListQuery.SortBy? = nil
        ) {
            self.subscriptionId = subscriptionId
            self.limit = limit
            self.offset = offset
            self.includeDeleted = includeDeleted
            self.status = status
            self.effectiveFrom = effectiveFrom
            self.updatedAt = updatedAt
            self.sortBy = sortBy
        }
    }
}

extension ChargebeeContracts7.Ramps.Request {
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

extension ChargebeeContracts7.Ramps.Request {
    public struct UpdateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts7.Ramps.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var effectiveFrom: Int64
        public var description: String?
        public var couponsToRemove: [String]?
        public var discountsToRemove: [String]?
        public var itemsToRemove: [String]?
        public var billingConfiguration: ChargebeeContracts7.Ramps.Request.Update.BillingConfiguration?
        public var contractTerm: ChargebeeContracts7.Ramps.Request.Update.ContractTerm?
        public var itemsToAdd: ChargebeeContracts7.Ramps.Request.Update.ItemsToAdd?
        public var itemsToUpdate: ChargebeeContracts7.Ramps.Request.Update.ItemsToUpdate?
        public var itemTiers: ChargebeeContracts7.Ramps.Request.Update.ItemTiers?
        public var couponsToAdd: ChargebeeContracts7.Ramps.Request.Update.CouponsToAdd?
        public var discountsToAdd: ChargebeeContracts7.Ramps.Request.Update.DiscountsToAdd?

        public init(
            effectiveFrom: Int64,
            description: String? = nil,
            couponsToRemove: [String]? = nil,
            discountsToRemove: [String]? = nil,
            itemsToRemove: [String]? = nil,
            billingConfiguration: ChargebeeContracts7.Ramps.Request.Update.BillingConfiguration? = nil,
            contractTerm: ChargebeeContracts7.Ramps.Request.Update.ContractTerm? = nil,
            itemsToAdd: ChargebeeContracts7.Ramps.Request.Update.ItemsToAdd? = nil,
            itemsToUpdate: ChargebeeContracts7.Ramps.Request.Update.ItemsToUpdate? = nil,
            itemTiers: ChargebeeContracts7.Ramps.Request.Update.ItemTiers? = nil,
            couponsToAdd: ChargebeeContracts7.Ramps.Request.Update.CouponsToAdd? = nil,
            discountsToAdd: ChargebeeContracts7.Ramps.Request.Update.DiscountsToAdd? = nil
        ) {
            self.effectiveFrom = effectiveFrom
            self.description = description
            self.couponsToRemove = couponsToRemove
            self.discountsToRemove = discountsToRemove
            self.itemsToRemove = itemsToRemove
            self.billingConfiguration = billingConfiguration
            self.contractTerm = contractTerm
            self.itemsToAdd = itemsToAdd
            self.itemsToUpdate = itemsToUpdate
            self.itemTiers = itemTiers
            self.couponsToAdd = couponsToAdd
            self.discountsToAdd = discountsToAdd
        }
    }
}

extension ChargebeeContracts7.Ramps.Request {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts7.Ramps {
    public enum Reply {}
}

extension ChargebeeContracts7.Ramps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var ramp: Chargebee.Ramp

        public init(ramp: Chargebee.Ramp) {
            self.ramp = ramp
        }
    }
}

extension ChargebeeContracts7.Ramps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts7.Ramps.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts7.Ramps.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts7.Ramps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var ramp: Chargebee.Ramp

        public init(ramp: Chargebee.Ramp) {
            self.ramp = ramp
        }
    }
}

extension ChargebeeContracts7.Ramps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var ramp: Chargebee.Ramp

        public init(ramp: Chargebee.Ramp) {
            self.ramp = ramp
        }
    }
}

extension ChargebeeContracts7.Ramps.Request.GetHeaders {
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

extension ChargebeeContracts7.Ramps.Request.GetHeaders {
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

extension ChargebeeContracts7.Ramps.Request.ListQuery.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Ramps.Request.ListQuery.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Ramps.Request.ListQuery.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case scheduled
        case succeeded
        case failed
        case draft
    }
}

extension ChargebeeContracts7.Ramps.Request.ListQuery.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case scheduled
        case succeeded
        case failed
        case draft
    }
}

extension ChargebeeContracts7.Ramps.Request.ListQuery.SortBy.Asc {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Ramps.Request.ListQuery.SortBy.Desc {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Ramps.Request.ListQuery.SortBy {
    public enum Asc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case effectiveFrom = "effective_from"
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts7.Ramps.Request.ListQuery.SortBy {
    public enum Desc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case effectiveFrom = "effective_from"
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts7.Ramps.Request.ListQuery {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `in`: ChargebeeContracts7.Ramps.Request.ListQuery.Status.In?
        public var `is`: ChargebeeContracts7.Ramps.Request.ListQuery.Status.Is?

        public init(in: ChargebeeContracts7.Ramps.Request.ListQuery.Status.In? = nil, is: ChargebeeContracts7.Ramps.Request.ListQuery.Status.Is? = nil) {
            self.`in` = `in`
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts7.Ramps.Request.ListQuery {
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

extension ChargebeeContracts7.Ramps.Request.ListQuery {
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

extension ChargebeeContracts7.Ramps.Request.ListQuery {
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

extension ChargebeeContracts7.Ramps.Request.ListQuery {
    @Form(keys: .snake)
    public struct SortBy: Hashable, Sendable, Form.Coded {
        public var asc: ChargebeeContracts7.Ramps.Request.ListQuery.SortBy.Asc?
        public var desc: ChargebeeContracts7.Ramps.Request.ListQuery.SortBy.Desc?
        @Remaining
        public var additional: [String: String]

        public init(asc: ChargebeeContracts7.Ramps.Request.ListQuery.SortBy.Asc? = nil, desc: ChargebeeContracts7.Ramps.Request.ListQuery.SortBy.Desc? = nil, additional: [String: String] = [:]) {
            self.asc = asc
            self.desc = desc
            self.additional = additional
        }
    }
}

extension ChargebeeContracts7.Ramps.Request.ListHeaders {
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

extension ChargebeeContracts7.Ramps.Request.ListHeaders {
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

extension ChargebeeContracts7.Ramps.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var ramp: Chargebee.Ramp

        public init(ramp: Chargebee.Ramp) {
            self.ramp = ramp
        }
    }
}

extension ChargebeeContracts7.Ramps.Request.UpdateHeaders {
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

extension ChargebeeContracts7.Ramps.Request.UpdateHeaders {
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

extension ChargebeeContracts7.Ramps.Request.Update.ContractTerm.ActionAtTermEnd {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Ramps.Request.Update.ContractTerm {
    public enum ActionAtTermEnd: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
        case renewOnce = "renew_once"
    }
}

extension ChargebeeContracts7.Ramps.Request.Update.ItemsToAdd.ChargeOnEvent {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Ramps.Request.Update.ItemsToAdd.ChargeOnOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Ramps.Request.Update.ItemsToAdd.ProrationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Ramps.Request.Update.ItemsToAdd {
    public enum ChargeOnEvent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
    }
}

extension ChargebeeContracts7.Ramps.Request.Update.ItemsToAdd {
    public enum ChargeOnOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case onEvent = "on_event"
    }
}

extension ChargebeeContracts7.Ramps.Request.Update.ItemsToAdd {
    public enum ProrationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fullTerm = "full_term"
        case partialTerm = "partial_term"
        case none
    }
}

extension ChargebeeContracts7.Ramps.Request.Update.ItemsToUpdate.ChargeOnEvent {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Ramps.Request.Update.ItemsToUpdate.ChargeOnOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Ramps.Request.Update.ItemsToUpdate.ProrationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Ramps.Request.Update.ItemsToUpdate {
    public enum ChargeOnEvent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
    }
}

extension ChargebeeContracts7.Ramps.Request.Update.ItemsToUpdate {
    public enum ChargeOnOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case onEvent = "on_event"
    }
}

extension ChargebeeContracts7.Ramps.Request.Update.ItemsToUpdate {
    public enum ProrationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fullTerm = "full_term"
        case partialTerm = "partial_term"
        case none
    }
}

extension ChargebeeContracts7.Ramps.Request.Update.ItemTiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Ramps.Request.Update.ItemTiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts7.Ramps.Request.Update.DiscountsToAdd.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Ramps.Request.Update.DiscountsToAdd.DurationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Ramps.Request.Update.DiscountsToAdd.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Ramps.Request.Update.DiscountsToAdd {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case specificItemPrice = "specific_item_price"
    }
}

extension ChargebeeContracts7.Ramps.Request.Update.DiscountsToAdd {
    public enum DurationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts7.Ramps.Request.Update.DiscountsToAdd {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts7.Ramps.Request.Update {
    @Form(keys: .snake)
    public struct BillingConfiguration: Hashable, Sendable, Form.Coded {
        public var poNumber: String?

        public init(poNumber: String? = nil) {
            self.poNumber = poNumber
        }
    }
}

extension ChargebeeContracts7.Ramps.Request.Update {
    @Form(keys: .snake)
    public struct ContractTerm: Hashable, Sendable, Form.Coded {
        public var actionAtTermEnd: ChargebeeContracts7.Ramps.Request.Update.ContractTerm.ActionAtTermEnd?
        public var cancellationCutoffPeriod: Int32?
        public var renewalBillingCycles: Int32?

        public init(actionAtTermEnd: ChargebeeContracts7.Ramps.Request.Update.ContractTerm.ActionAtTermEnd? = nil, cancellationCutoffPeriod: Int32? = nil, renewalBillingCycles: Int32? = nil) {
            self.actionAtTermEnd = actionAtTermEnd
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
            self.renewalBillingCycles = renewalBillingCycles
        }
    }
}

extension ChargebeeContracts7.Ramps.Request.Update {
    @Form(keys: .snake)
    public struct ItemsToAdd: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]
        public var quantity: [Int32]?
        public var quantityInDecimal: [String]?
        public var unitPrice: [Int64]?
        public var unitPriceInDecimal: [String]?
        public var billingCycles: [Int32]?
        public var servicePeriodDays: [Int32]?
        public var chargeOnEvent: [ChargebeeContracts7.Ramps.Request.Update.ItemsToAdd.ChargeOnEvent]?
        public var chargeOnce: [Bool]?
        public var chargeOnOption: [ChargebeeContracts7.Ramps.Request.Update.ItemsToAdd.ChargeOnOption]?
        public var description: [String]?
        public var prorationType: [ChargebeeContracts7.Ramps.Request.Update.ItemsToAdd.ProrationType]?

        public init(
            itemPriceId: [String],
            quantity: [Int32]? = nil,
            quantityInDecimal: [String]? = nil,
            unitPrice: [Int64]? = nil,
            unitPriceInDecimal: [String]? = nil,
            billingCycles: [Int32]? = nil,
            servicePeriodDays: [Int32]? = nil,
            chargeOnEvent: [ChargebeeContracts7.Ramps.Request.Update.ItemsToAdd.ChargeOnEvent]? = nil,
            chargeOnce: [Bool]? = nil,
            chargeOnOption: [ChargebeeContracts7.Ramps.Request.Update.ItemsToAdd.ChargeOnOption]? = nil,
            description: [String]? = nil,
            prorationType: [ChargebeeContracts7.Ramps.Request.Update.ItemsToAdd.ProrationType]? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.unitPrice = unitPrice
            self.unitPriceInDecimal = unitPriceInDecimal
            self.billingCycles = billingCycles
            self.servicePeriodDays = servicePeriodDays
            self.chargeOnEvent = chargeOnEvent
            self.chargeOnce = chargeOnce
            self.chargeOnOption = chargeOnOption
            self.description = description
            self.prorationType = prorationType
        }
    }
}

extension ChargebeeContracts7.Ramps.Request.Update {
    @Form(keys: .snake)
    public struct ItemsToUpdate: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]
        public var quantity: [Int32]?
        public var quantityInDecimal: [String]?
        public var unitPrice: [Int64]?
        public var unitPriceInDecimal: [String]?
        public var billingCycles: [Int32]?
        public var servicePeriodDays: [Int32]?
        public var chargeOnEvent: [ChargebeeContracts7.Ramps.Request.Update.ItemsToUpdate.ChargeOnEvent]?
        public var chargeOnce: [Bool]?
        public var chargeOnOption: [ChargebeeContracts7.Ramps.Request.Update.ItemsToUpdate.ChargeOnOption]?
        public var description: [String]?
        public var prorationType: [ChargebeeContracts7.Ramps.Request.Update.ItemsToUpdate.ProrationType]?

        public init(
            itemPriceId: [String],
            quantity: [Int32]? = nil,
            quantityInDecimal: [String]? = nil,
            unitPrice: [Int64]? = nil,
            unitPriceInDecimal: [String]? = nil,
            billingCycles: [Int32]? = nil,
            servicePeriodDays: [Int32]? = nil,
            chargeOnEvent: [ChargebeeContracts7.Ramps.Request.Update.ItemsToUpdate.ChargeOnEvent]? = nil,
            chargeOnce: [Bool]? = nil,
            chargeOnOption: [ChargebeeContracts7.Ramps.Request.Update.ItemsToUpdate.ChargeOnOption]? = nil,
            description: [String]? = nil,
            prorationType: [ChargebeeContracts7.Ramps.Request.Update.ItemsToUpdate.ProrationType]? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.unitPrice = unitPrice
            self.unitPriceInDecimal = unitPriceInDecimal
            self.billingCycles = billingCycles
            self.servicePeriodDays = servicePeriodDays
            self.chargeOnEvent = chargeOnEvent
            self.chargeOnce = chargeOnce
            self.chargeOnOption = chargeOnOption
            self.description = description
            self.prorationType = prorationType
        }
    }
}

extension ChargebeeContracts7.Ramps.Request.Update {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts7.Ramps.Request.Update.ItemTiers.PricingType]?
        public var packageSize: [Int32]?

        public init(
            itemPriceId: [String]? = nil,
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil,
            pricingType: [ChargebeeContracts7.Ramps.Request.Update.ItemTiers.PricingType]? = nil,
            packageSize: [Int32]? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.startingUnit = startingUnit
            self.endingUnit = endingUnit
            self.price = price
            self.startingUnitInDecimal = startingUnitInDecimal
            self.endingUnitInDecimal = endingUnitInDecimal
            self.priceInDecimal = priceInDecimal
            self.pricingType = pricingType
            self.packageSize = packageSize
        }
    }
}

extension ChargebeeContracts7.Ramps.Request.Update {
    @Form(keys: .snake)
    public struct CouponsToAdd: Hashable, Sendable, Form.Coded {
        public var couponId: [String]?
        public var applyTill: [Int64]?

        public init(couponId: [String]? = nil, applyTill: [Int64]? = nil) {
            self.couponId = couponId
            self.applyTill = applyTill
        }
    }
}

extension ChargebeeContracts7.Ramps.Request.Update {
    @Form(keys: .snake)
    public struct DiscountsToAdd: Hashable, Sendable, Form.Coded {
        public var applyOn: [ChargebeeContracts7.Ramps.Request.Update.DiscountsToAdd.ApplyOn]
        public var durationType: [ChargebeeContracts7.Ramps.Request.Update.DiscountsToAdd.DurationType]
        public var percentage: [Double]?
        public var amount: [Int64]?
        public var quantity: [Int32]?
        public var period: [Int32]?
        public var periodUnit: [ChargebeeContracts7.Ramps.Request.Update.DiscountsToAdd.PeriodUnit]?
        public var includedInMrr: [Bool]?
        public var itemPriceId: [String]?
        public var description: [String]?

        public init(
            applyOn: [ChargebeeContracts7.Ramps.Request.Update.DiscountsToAdd.ApplyOn],
            durationType: [ChargebeeContracts7.Ramps.Request.Update.DiscountsToAdd.DurationType],
            percentage: [Double]? = nil,
            amount: [Int64]? = nil,
            quantity: [Int32]? = nil,
            period: [Int32]? = nil,
            periodUnit: [ChargebeeContracts7.Ramps.Request.Update.DiscountsToAdd.PeriodUnit]? = nil,
            includedInMrr: [Bool]? = nil,
            itemPriceId: [String]? = nil,
            description: [String]? = nil
        ) {
            self.applyOn = applyOn
            self.durationType = durationType
            self.percentage = percentage
            self.amount = amount
            self.quantity = quantity
            self.period = period
            self.periodUnit = periodUnit
            self.includedInMrr = includedInMrr
            self.itemPriceId = itemPriceId
            self.description = description
        }
    }
}

extension ChargebeeContracts7.Ramps.Request.DeleteHeaders {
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

extension ChargebeeContracts7.Ramps.Request.DeleteHeaders {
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
