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
    public struct Pc2MigrationItems: Pc2MigrationItems.Interface, Sendable {
        public protocol Interface {
            var applicableItems: ChargebeeContracts7.Pc2MigrationItems.ApplicableItems { get }
            func get(pc2MigrationItemId: String, _ headers: ChargebeeContracts7.Pc2MigrationItems.Request.GetHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItems.Reply.Get
            func update(
                pc2MigrationItemId: String,
                _ headers: ChargebeeContracts7.Pc2MigrationItems.Request.UpdateHeaders,
                _ request: ChargebeeContracts7.Pc2MigrationItems.Request.Update
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItems.Reply.Update
            func delete(
                pc2MigrationItemId: String,
                _ headers: ChargebeeContracts7.Pc2MigrationItems.Request.DeleteHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItems.Reply.Delete
            func list(
                _ query: ChargebeeContracts7.Pc2MigrationItems.Request.ListQuery,
                _ headers: ChargebeeContracts7.Pc2MigrationItems.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItems.Reply.List
            func create(
                _ headers: ChargebeeContracts7.Pc2MigrationItems.Request.CreateHeaders,
                _ request: ChargebeeContracts7.Pc2MigrationItems.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItems.Reply.Create
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItems: HTTP.Interface {}

extension ChargebeeContracts7.Pc2MigrationItems.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/pc2_migration_items/applicable_items")
        "api/v2/pc2_migration_items"
        \.pc2MigrationItemId
        HTTP.Header.record(ChargebeeContracts7.Pc2MigrationItems.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/pc2_migration_items"
        \.pc2MigrationItemId
        HTTP.Header.record(ChargebeeContracts7.Pc2MigrationItems.Request.UpdateHeaders.self)
        HTTP.Body.form(ChargebeeContracts7.Pc2MigrationItems.Request.Update.self)
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/pc2_migration_items"
        \.pc2MigrationItemId
        "delete"
        HTTP.Header.record(ChargebeeContracts7.Pc2MigrationItems.Request.DeleteHeaders.self)
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/pc2_migration_items"
        HTTP.Query.form(ChargebeeContracts7.Pc2MigrationItems.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts7.Pc2MigrationItems.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/pc2_migration_items"
        HTTP.Header.record(ChargebeeContracts7.Pc2MigrationItems.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts7.Pc2MigrationItems.Request.Create.self)
    }
}

extension ChargebeeContracts7.Pc2MigrationItems {
    public enum Request {}
}

extension ChargebeeContracts7.Pc2MigrationItems.Request {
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

extension ChargebeeContracts7.Pc2MigrationItems.Request {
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

extension ChargebeeContracts7.Pc2MigrationItems.Request {
    @Form(keys: .snake)
    public struct Update: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var id: String?
        public var pc2MigrationItemFamilyId: String?
        public var description: String?
        public var metadata: String?
        public var isGiftable: Bool?
        public var isShippable: Bool?
        public var enabledForCheckout: Bool?
        public var enabledInPortal: Bool?
        public var redirectUrl: String?
        public var isRecurring: Bool?
        public var giftClaimRedirectUrl: String?
        public var includedInMrr: Bool?
        public var unit: String?
        public var pc2MigrationItemPrices: ChargebeeContracts7.Pc2MigrationItems.Request.Update.Pc2MigrationItemPrices?

        public init(
            name: String? = nil,
            id: String? = nil,
            pc2MigrationItemFamilyId: String? = nil,
            description: String? = nil,
            metadata: String? = nil,
            isGiftable: Bool? = nil,
            isShippable: Bool? = nil,
            enabledForCheckout: Bool? = nil,
            enabledInPortal: Bool? = nil,
            redirectUrl: String? = nil,
            isRecurring: Bool? = nil,
            giftClaimRedirectUrl: String? = nil,
            includedInMrr: Bool? = nil,
            unit: String? = nil,
            pc2MigrationItemPrices: ChargebeeContracts7.Pc2MigrationItems.Request.Update.Pc2MigrationItemPrices? = nil
        ) {
            self.name = name
            self.id = id
            self.pc2MigrationItemFamilyId = pc2MigrationItemFamilyId
            self.description = description
            self.metadata = metadata
            self.isGiftable = isGiftable
            self.isShippable = isShippable
            self.enabledForCheckout = enabledForCheckout
            self.enabledInPortal = enabledInPortal
            self.redirectUrl = redirectUrl
            self.isRecurring = isRecurring
            self.giftClaimRedirectUrl = giftClaimRedirectUrl
            self.includedInMrr = includedInMrr
            self.unit = unit
            self.pc2MigrationItemPrices = pc2MigrationItemPrices
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.Request {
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

extension ChargebeeContracts7.Pc2MigrationItems.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pc2MigrationItemFamily: ChargebeeContracts7.Pc2MigrationItems.Request.ListQuery.Pc2MigrationItemFamily
        public var limit: Int32?
        public var offset: String?

        public init(pc2MigrationItemFamily: ChargebeeContracts7.Pc2MigrationItems.Request.ListQuery.Pc2MigrationItemFamily, limit: Int32? = nil, offset: String? = nil) {
            self.pc2MigrationItemFamily = pc2MigrationItemFamily
            self.limit = limit
            self.offset = offset
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.Request {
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

extension ChargebeeContracts7.Pc2MigrationItems.Request {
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

extension ChargebeeContracts7.Pc2MigrationItems.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var id: String
        public var name: String
        public var pc1Type: ChargebeeContracts7.Pc2MigrationItems.Request.Create.Pc1Type
        public var pc2MigrationId: String
        public var pc2MigrationItemFamilyId: String?
        public var description: String?
        public var metadata: String?
        public var isGiftable: Bool?
        public var isShippable: Bool?
        public var enabledForCheckout: Bool?
        public var enabledInPortal: Bool?
        public var redirectUrl: String?
        public var isRecurring: Bool?
        public var giftClaimRedirectUrl: String?
        public var includedInMrr: Bool?
        public var unit: String?
        public var pc2MigrationItemPrices: ChargebeeContracts7.Pc2MigrationItems.Request.Create.Pc2MigrationItemPrices?

        public init(
            id: String,
            name: String,
            pc1Type: ChargebeeContracts7.Pc2MigrationItems.Request.Create.Pc1Type,
            pc2MigrationId: String,
            pc2MigrationItemFamilyId: String? = nil,
            description: String? = nil,
            metadata: String? = nil,
            isGiftable: Bool? = nil,
            isShippable: Bool? = nil,
            enabledForCheckout: Bool? = nil,
            enabledInPortal: Bool? = nil,
            redirectUrl: String? = nil,
            isRecurring: Bool? = nil,
            giftClaimRedirectUrl: String? = nil,
            includedInMrr: Bool? = nil,
            unit: String? = nil,
            pc2MigrationItemPrices: ChargebeeContracts7.Pc2MigrationItems.Request.Create.Pc2MigrationItemPrices? = nil
        ) {
            self.id = id
            self.name = name
            self.pc1Type = pc1Type
            self.pc2MigrationId = pc2MigrationId
            self.pc2MigrationItemFamilyId = pc2MigrationItemFamilyId
            self.description = description
            self.metadata = metadata
            self.isGiftable = isGiftable
            self.isShippable = isShippable
            self.enabledForCheckout = enabledForCheckout
            self.enabledInPortal = enabledInPortal
            self.redirectUrl = redirectUrl
            self.isRecurring = isRecurring
            self.giftClaimRedirectUrl = giftClaimRedirectUrl
            self.includedInMrr = includedInMrr
            self.unit = unit
            self.pc2MigrationItemPrices = pc2MigrationItemPrices
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItems {
    public enum Reply {}
}

extension ChargebeeContracts7.Pc2MigrationItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var pc2MigrationItem: Chargebee.Pc2MigrationItem

        public init(pc2MigrationItem: Chargebee.Pc2MigrationItem) {
            self.pc2MigrationItem = pc2MigrationItem
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var pc2MigrationItem: Chargebee.Pc2MigrationItem

        public init(pc2MigrationItem: Chargebee.Pc2MigrationItem) {
            self.pc2MigrationItem = pc2MigrationItem
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var isDeleted: Bool

        public init(isDeleted: Bool) {
            self.isDeleted = isDeleted
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts7.Pc2MigrationItems.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts7.Pc2MigrationItems.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var pc2MigrationItem: Chargebee.Pc2MigrationItem

        public init(pc2MigrationItem: Chargebee.Pc2MigrationItem) {
            self.pc2MigrationItem = pc2MigrationItem
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.Request.GetHeaders {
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

extension ChargebeeContracts7.Pc2MigrationItems.Request.GetHeaders {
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

extension ChargebeeContracts7.Pc2MigrationItems.Request.UpdateHeaders {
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

extension ChargebeeContracts7.Pc2MigrationItems.Request.UpdateHeaders {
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

extension ChargebeeContracts7.Pc2MigrationItems.Request.Update {
    @Form(keys: .snake)
    public struct Pc2MigrationItemPrices: Hashable, Sendable, Form.Coded {
        public var name: [String]
        public var refEntityId: [String]
        public var id: [String]?
        public var description: [String]?
        public var metadata: [String]?

        public init(name: [String], refEntityId: [String], id: [String]? = nil, description: [String]? = nil, metadata: [String]? = nil) {
            self.name = name
            self.refEntityId = refEntityId
            self.id = id
            self.description = description
            self.metadata = metadata
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.Request.DeleteHeaders {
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

extension ChargebeeContracts7.Pc2MigrationItems.Request.DeleteHeaders {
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

extension ChargebeeContracts7.Pc2MigrationItems.Request.ListQuery.Pc2MigrationItemFamily {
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

extension ChargebeeContracts7.Pc2MigrationItems.Request.ListQuery {
    @Form(keys: .snake)
    public struct Pc2MigrationItemFamily: Hashable, Sendable, Form.Coded {
        public var pc2MigrationId: ChargebeeContracts7.Pc2MigrationItems.Request.ListQuery.Pc2MigrationItemFamily.Pc2MigrationId?

        public init(pc2MigrationId: ChargebeeContracts7.Pc2MigrationItems.Request.ListQuery.Pc2MigrationItemFamily.Pc2MigrationId? = nil) {
            self.pc2MigrationId = pc2MigrationId
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.Request.ListHeaders {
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

extension ChargebeeContracts7.Pc2MigrationItems.Request.ListHeaders {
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

extension ChargebeeContracts7.Pc2MigrationItems.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var pc2MigrationItem: Chargebee.Pc2MigrationItem

        public init(pc2MigrationItem: Chargebee.Pc2MigrationItem) {
            self.pc2MigrationItem = pc2MigrationItem
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.Request.CreateHeaders {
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

extension ChargebeeContracts7.Pc2MigrationItems.Request.CreateHeaders {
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

extension ChargebeeContracts7.Pc2MigrationItems.Request.Create.Pc1Type {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Pc2MigrationItems.Request.Create {
    public enum Pc1Type: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case plan
        case addon
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.Request.Create {
    @Form(keys: .snake)
    public struct Pc2MigrationItemPrices: Hashable, Sendable, Form.Coded {
        public var name: [String]
        public var refEntityId: [String]
        public var id: [String]?
        public var description: [String]?
        public var metadata: [String]?

        public init(name: [String], refEntityId: [String], id: [String]? = nil, description: [String]? = nil, metadata: [String]? = nil) {
            self.name = name
            self.refEntityId = refEntityId
            self.id = id
            self.description = description
            self.metadata = metadata
        }
    }
}
