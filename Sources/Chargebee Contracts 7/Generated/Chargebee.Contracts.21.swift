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
    public struct Pc2MigrationItemPrices: Pc2MigrationItemPrices.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery,
                _ headers: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItemPrices.Reply.List
            func delete(
                pc2MigrationItemPriceId: String,
                _ headers: ChargebeeContracts7.Pc2MigrationItemPrices.Request.DeleteHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItemPrices.Reply.Delete
            func get(
                pc2MigrationItemPriceId: String,
                _ headers: ChargebeeContracts7.Pc2MigrationItemPrices.Request.GetHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItemPrices.Reply.Get
            func update(
                pc2MigrationItemPriceId: String,
                _ headers: ChargebeeContracts7.Pc2MigrationItemPrices.Request.UpdateHeaders,
                _ request: ChargebeeContracts7.Pc2MigrationItemPrices.Request.Update
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItemPrices.Reply.Update
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices: HTTP.Interface {}

extension ChargebeeContracts7.Pc2MigrationItemPrices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/pc2_migration_item_prices"
        HTTP.Query.form(ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/pc2_migration_item_prices"
        \.pc2MigrationItemPriceId
        "delete"
        HTTP.Header.record(ChargebeeContracts7.Pc2MigrationItemPrices.Request.DeleteHeaders.self)
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/pc2_migration_item_prices"
        \.pc2MigrationItemPriceId
        HTTP.Header.record(ChargebeeContracts7.Pc2MigrationItemPrices.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/pc2_migration_item_prices"
        \.pc2MigrationItemPriceId
        HTTP.Header.record(ChargebeeContracts7.Pc2MigrationItemPrices.Request.UpdateHeaders.self)
        HTTP.Body.form(ChargebeeContracts7.Pc2MigrationItemPrices.Request.Update.self)
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices {
    public enum Request {}
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var pc2MigrationId: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc2MigrationId?
        public var pc2MigrationItemId: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc2MigrationItemId?
        public var isInvalidPc1Id: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.IsInvalidPc1Id?
        public var pc1ItemType: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc1ItemType?
        public var isRecurring: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.IsRecurring?

        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            pc2MigrationId: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc2MigrationId? = nil,
            pc2MigrationItemId: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc2MigrationItemId? = nil,
            isInvalidPc1Id: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.IsInvalidPc1Id? = nil,
            pc1ItemType: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc1ItemType? = nil,
            isRecurring: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.IsRecurring? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.pc2MigrationId = pc2MigrationId
            self.pc2MigrationItemId = pc2MigrationItemId
            self.isInvalidPc1Id = isInvalidPc1Id
            self.pc1ItemType = pc1ItemType
            self.isRecurring = isRecurring
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request {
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

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request {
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

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request {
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

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request {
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

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var pc2MigrationItemId: String?
        public var description: String?
        public var metadata: String?
        public var sanitizedPc1Id: String?
        public var isPrimaryAttachedItem: Bool?

        public init(name: String? = nil, pc2MigrationItemId: String? = nil, description: String? = nil, metadata: String? = nil, sanitizedPc1Id: String? = nil, isPrimaryAttachedItem: Bool? = nil) {
            self.name = name
            self.pc2MigrationItemId = pc2MigrationItemId
            self.description = description
            self.metadata = metadata
            self.sanitizedPc1Id = sanitizedPc1Id
            self.isPrimaryAttachedItem = isPrimaryAttachedItem
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices {
    public enum Reply {}
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts7.Pc2MigrationItemPrices.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts7.Pc2MigrationItemPrices.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var isDeleted: Bool

        public init(isDeleted: Bool) {
            self.isDeleted = isDeleted
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var pc2MigrationItemPrice: Chargebee.Pc2MigrationItemPrice

        public init(pc2MigrationItemPrice: Chargebee.Pc2MigrationItemPrice) {
            self.pc2MigrationItemPrice = pc2MigrationItemPrice
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var pc2MigrationItemPrice: Chargebee.Pc2MigrationItemPrice

        public init(pc2MigrationItemPrice: Chargebee.Pc2MigrationItemPrice) {
            self.pc2MigrationItemPrice = pc2MigrationItemPrice
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.IsInvalidPc1Id.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.IsInvalidPc1Id {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc1ItemType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc1ItemType.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc1ItemType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc1ItemType.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc1ItemType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc1ItemType {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc1ItemType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc1ItemType {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.IsRecurring.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.IsRecurring {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct Pc2MigrationId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct Pc2MigrationItemId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct IsInvalidPc1Id: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.IsInvalidPc1Id.Is?

        public init(is: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.IsInvalidPc1Id.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct Pc1ItemType: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc1ItemType.Is?
        public var isNot: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc1ItemType.IsNot?
        public var `in`: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc1ItemType.In?
        public var notIn: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc1ItemType.NotIn?

        public init(
            is: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc1ItemType.Is? = nil,
            isNot: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc1ItemType.IsNot? = nil,
            in: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc1ItemType.In? = nil,
            notIn: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.Pc1ItemType.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct IsRecurring: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.IsRecurring.Is?

        public init(is: ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListQuery.IsRecurring.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListHeaders {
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

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.ListHeaders {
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

extension ChargebeeContracts7.Pc2MigrationItemPrices.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var pc2MigrationItemPrice: Chargebee.Pc2MigrationItemPrice

        public init(pc2MigrationItemPrice: Chargebee.Pc2MigrationItemPrice) {
            self.pc2MigrationItemPrice = pc2MigrationItemPrice
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.DeleteHeaders {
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

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.DeleteHeaders {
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

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.GetHeaders {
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

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.GetHeaders {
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

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.UpdateHeaders {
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

extension ChargebeeContracts7.Pc2MigrationItemPrices.Request.UpdateHeaders {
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
