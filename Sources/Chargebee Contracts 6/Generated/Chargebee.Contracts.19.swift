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

extension ChargebeeContracts6 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PriceRamps: PriceRamps.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: ChargebeeContracts6.PriceRamps.Request.ListQuery,
                _ headers: ChargebeeContracts6.PriceRamps.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PriceRamps.Reply.List
            func create(
                _ headers: ChargebeeContracts6.PriceRamps.Request.CreateHeaders,
                _ request: ChargebeeContracts6.PriceRamps.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PriceRamps.Reply.Create
            func delete(priceRampId: String, _ headers: ChargebeeContracts6.PriceRamps.Request.DeleteHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts6.PriceRamps.Reply.Delete
            func get(priceRampId: String, _ headers: ChargebeeContracts6.PriceRamps.Request.GetHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts6.PriceRamps.Reply.Get
            func update(
                priceRampId: String,
                _ headers: ChargebeeContracts6.PriceRamps.Request.UpdateHeaders,
                _ request: ChargebeeContracts6.PriceRamps.Request.Update
            ) async throws(Chargebee.Failure) -> ChargebeeContracts6.PriceRamps.Reply.Update
        }
    }
}

extension ChargebeeContracts6.PriceRamps: HTTP.Interface {}

extension ChargebeeContracts6.PriceRamps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/price_ramps"
        HTTP.Query.form(ChargebeeContracts6.PriceRamps.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts6.PriceRamps.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts6.PriceRamps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/price_ramps"
        HTTP.Header.record(ChargebeeContracts6.PriceRamps.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts6.PriceRamps.Request.Create.self)
    }
}

extension ChargebeeContracts6.PriceRamps.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/price_ramps"
        \.priceRampId
        "delete"
        HTTP.Header.record(ChargebeeContracts6.PriceRamps.Request.DeleteHeaders.self)
    }
}

extension ChargebeeContracts6.PriceRamps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/price_ramps"
        \.priceRampId
        HTTP.Header.record(ChargebeeContracts6.PriceRamps.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts6.PriceRamps.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/price_ramps"
        \.priceRampId
        HTTP.Header.record(ChargebeeContracts6.PriceRamps.Request.UpdateHeaders.self)
        HTTP.Body.form(ChargebeeContracts6.PriceRamps.Request.Update.self)
    }
}

extension ChargebeeContracts6.PriceRamps {
    public enum Request {}
}

extension ChargebeeContracts6.PriceRamps.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var id: ChargebeeContracts6.PriceRamps.Request.ListQuery.Id?
        public var itemPriceId: ChargebeeContracts6.PriceRamps.Request.ListQuery.ItemPriceId?
        public var status: ChargebeeContracts6.PriceRamps.Request.ListQuery.Status?
        public var updatedAt: ChargebeeContracts6.PriceRamps.Request.ListQuery.UpdatedAt?
        public var businessEntityId: ChargebeeContracts6.PriceRamps.Request.ListQuery.BusinessEntityId?
        public var includeSiteLevelResources: ChargebeeContracts6.PriceRamps.Request.ListQuery.IncludeSiteLevelResources?
        public var sortBy: ChargebeeContracts6.PriceRamps.Request.ListQuery.SortBy?

        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            id: ChargebeeContracts6.PriceRamps.Request.ListQuery.Id? = nil,
            itemPriceId: ChargebeeContracts6.PriceRamps.Request.ListQuery.ItemPriceId? = nil,
            status: ChargebeeContracts6.PriceRamps.Request.ListQuery.Status? = nil,
            updatedAt: ChargebeeContracts6.PriceRamps.Request.ListQuery.UpdatedAt? = nil,
            businessEntityId: ChargebeeContracts6.PriceRamps.Request.ListQuery.BusinessEntityId? = nil,
            includeSiteLevelResources: ChargebeeContracts6.PriceRamps.Request.ListQuery.IncludeSiteLevelResources? = nil,
            sortBy: ChargebeeContracts6.PriceRamps.Request.ListQuery.SortBy? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.id = id
            self.itemPriceId = itemPriceId
            self.status = status
            self.updatedAt = updatedAt
            self.businessEntityId = businessEntityId
            self.includeSiteLevelResources = includeSiteLevelResources
            self.sortBy = sortBy
        }
    }
}

extension ChargebeeContracts6.PriceRamps.Request {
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

extension ChargebeeContracts6.PriceRamps.Request {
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

extension ChargebeeContracts6.PriceRamps.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var itemPriceId: String
        public var businessEntityId: String?
        public var rampIntervals: ChargebeeContracts6.PriceRamps.Request.Create.RampIntervals?

        public init(itemPriceId: String, businessEntityId: String? = nil, rampIntervals: ChargebeeContracts6.PriceRamps.Request.Create.RampIntervals? = nil) {
            self.itemPriceId = itemPriceId
            self.businessEntityId = businessEntityId
            self.rampIntervals = rampIntervals
        }
    }
}

extension ChargebeeContracts6.PriceRamps.Request {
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

extension ChargebeeContracts6.PriceRamps.Request {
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

extension ChargebeeContracts6.PriceRamps.Request {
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

extension ChargebeeContracts6.PriceRamps.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var status: ChargebeeContracts6.PriceRamps.Request.Update.Status?
        public var rampIntervals: ChargebeeContracts6.PriceRamps.Request.Update.RampIntervals?

        public init(status: ChargebeeContracts6.PriceRamps.Request.Update.Status? = nil, rampIntervals: ChargebeeContracts6.PriceRamps.Request.Update.RampIntervals? = nil) {
            self.status = status
            self.rampIntervals = rampIntervals
        }
    }
}

extension ChargebeeContracts6.PriceRamps {
    public enum Reply {}
}

extension ChargebeeContracts6.PriceRamps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts6.PriceRamps.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts6.PriceRamps.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts6.PriceRamps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var priceRamp: Chargebee.PriceRamp

        public init(priceRamp: Chargebee.PriceRamp) {
            self.priceRamp = priceRamp
        }
    }
}

extension ChargebeeContracts6.PriceRamps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var priceRamp: Chargebee.PriceRamp

        public init(priceRamp: Chargebee.PriceRamp) {
            self.priceRamp = priceRamp
        }
    }
}

extension ChargebeeContracts6.PriceRamps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var priceRamp: Chargebee.PriceRamp

        public init(priceRamp: Chargebee.PriceRamp) {
            self.priceRamp = priceRamp
        }
    }
}

extension ChargebeeContracts6.PriceRamps.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var priceRamp: Chargebee.PriceRamp

        public init(priceRamp: Chargebee.PriceRamp) {
            self.priceRamp = priceRamp
        }
    }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery.BusinessEntityId.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery.BusinessEntityId {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery.IncludeSiteLevelResources.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery.IncludeSiteLevelResources {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery.SortBy.Asc {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery.SortBy.Desc {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery.SortBy {
    public enum Asc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case status
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery.SortBy {
    public enum Desc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case status
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery {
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

extension ChargebeeContracts6.PriceRamps.Request.ListQuery {
    @Form(keys: .snake)
    public struct ItemPriceId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts6.PriceRamps.Request.ListQuery {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.PriceRamps.Request.ListQuery.Status.Is?
        public var isNot: ChargebeeContracts6.PriceRamps.Request.ListQuery.Status.IsNot?
        public var `in`: ChargebeeContracts6.PriceRamps.Request.ListQuery.Status.In?
        public var notIn: ChargebeeContracts6.PriceRamps.Request.ListQuery.Status.NotIn?

        public init(
            is: ChargebeeContracts6.PriceRamps.Request.ListQuery.Status.Is? = nil,
            isNot: ChargebeeContracts6.PriceRamps.Request.ListQuery.Status.IsNot? = nil,
            in: ChargebeeContracts6.PriceRamps.Request.ListQuery.Status.In? = nil,
            notIn: ChargebeeContracts6.PriceRamps.Request.ListQuery.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery {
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

extension ChargebeeContracts6.PriceRamps.Request.ListQuery {
    @Form(keys: .snake)
    public struct BusinessEntityId: Hashable, Sendable, Form.Coded {
        public var isPresent: ChargebeeContracts6.PriceRamps.Request.ListQuery.BusinessEntityId.IsPresent?
        public var `is`: String?

        public init(isPresent: ChargebeeContracts6.PriceRamps.Request.ListQuery.BusinessEntityId.IsPresent? = nil, is: String? = nil) {
            self.isPresent = isPresent
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery {
    @Form(keys: .snake)
    public struct IncludeSiteLevelResources: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts6.PriceRamps.Request.ListQuery.IncludeSiteLevelResources.Is?

        public init(is: ChargebeeContracts6.PriceRamps.Request.ListQuery.IncludeSiteLevelResources.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts6.PriceRamps.Request.ListQuery {
    @Form(keys: .snake)
    public struct SortBy: Hashable, Sendable, Form.Coded {
        public var asc: ChargebeeContracts6.PriceRamps.Request.ListQuery.SortBy.Asc?
        public var desc: ChargebeeContracts6.PriceRamps.Request.ListQuery.SortBy.Desc?
        @Remaining
        public var additional: [String: String]

        public init(
            asc: ChargebeeContracts6.PriceRamps.Request.ListQuery.SortBy.Asc? = nil,
            desc: ChargebeeContracts6.PriceRamps.Request.ListQuery.SortBy.Desc? = nil,
            additional: [String: String] = [:]
        ) {
            self.asc = asc
            self.desc = desc
            self.additional = additional
        }
    }
}

extension ChargebeeContracts6.PriceRamps.Request.ListHeaders {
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

extension ChargebeeContracts6.PriceRamps.Request.ListHeaders {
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

extension ChargebeeContracts6.PriceRamps.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var priceRamp: Chargebee.PriceRamp

        public init(priceRamp: Chargebee.PriceRamp) {
            self.priceRamp = priceRamp
        }
    }
}

extension ChargebeeContracts6.PriceRamps.Request.CreateHeaders {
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

extension ChargebeeContracts6.PriceRamps.Request.CreateHeaders {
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

extension ChargebeeContracts6.PriceRamps.Request.Create {
    @Form(keys: .snake)
    public struct RampIntervals: Hashable, Sendable, Form.Coded {
        public var startingBillingCycle: [Int32]
        public var endingBillingCycle: [Int32]?
        public var applyCatalogPrice: [Bool]?
        public var price: [Int64]?
        public var priceInDecimal: [String]?

        public init(startingBillingCycle: [Int32], endingBillingCycle: [Int32]? = nil, applyCatalogPrice: [Bool]? = nil, price: [Int64]? = nil, priceInDecimal: [String]? = nil) {
            self.startingBillingCycle = startingBillingCycle
            self.endingBillingCycle = endingBillingCycle
            self.applyCatalogPrice = applyCatalogPrice
            self.price = price
            self.priceInDecimal = priceInDecimal
        }
    }
}

extension ChargebeeContracts6.PriceRamps.Request.DeleteHeaders {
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

extension ChargebeeContracts6.PriceRamps.Request.DeleteHeaders {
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

extension ChargebeeContracts6.PriceRamps.Request.GetHeaders {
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

extension ChargebeeContracts6.PriceRamps.Request.GetHeaders {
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

extension ChargebeeContracts6.PriceRamps.Request.UpdateHeaders {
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

extension ChargebeeContracts6.PriceRamps.Request.UpdateHeaders {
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

extension ChargebeeContracts6.PriceRamps.Request.Update.Status {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.PriceRamps.Request.Update {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
    }
}

extension ChargebeeContracts6.PriceRamps.Request.Update {
    @Form(keys: .snake)
    public struct RampIntervals: Hashable, Sendable, Form.Coded {
        public var startingBillingCycle: [Int32]
        public var endingBillingCycle: [Int32]?
        public var applyCatalogPrice: [Bool]?
        public var price: [Int64]?
        public var priceInDecimal: [String]?

        public init(startingBillingCycle: [Int32], endingBillingCycle: [Int32]? = nil, applyCatalogPrice: [Bool]? = nil, price: [Int64]? = nil, priceInDecimal: [String]? = nil) {
            self.startingBillingCycle = startingBillingCycle
            self.endingBillingCycle = endingBillingCycle
            self.applyCatalogPrice = applyCatalogPrice
            self.price = price
            self.priceInDecimal = priceInDecimal
        }
    }
}
