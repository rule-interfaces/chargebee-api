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

extension ChargebeeContracts7.Pc2MigrationItems {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApplicableItems: ApplicableItems.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request.ListQuery,
                _ headers: ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Reply.List
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.ApplicableItems: HTTP.Interface {}

extension ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/pc2_migration_items/applicable_items"
        HTTP.Query.form(ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.ApplicableItems {
    public enum Request {}
}

extension ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var isRecurring: ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request.ListQuery.IsRecurring
        public var limit: Int32?
        public var offset: String?

        public init(isRecurring: ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request.ListQuery.IsRecurring, limit: Int32? = nil, offset: String? = nil) {
            self.isRecurring = isRecurring
            self.limit = limit
            self.offset = offset
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request {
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

extension ChargebeeContracts7.Pc2MigrationItems.ApplicableItems {
    public enum Reply {}
}

extension ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request.ListQuery.IsRecurring.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request.ListQuery.IsRecurring {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request.ListQuery {
    @Form(keys: .snake)
    public struct IsRecurring: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request.ListQuery.IsRecurring.Is?

        public init(is: ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request.ListQuery.IsRecurring.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request.ListHeaders {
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

extension ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Request.ListHeaders {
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

extension ChargebeeContracts7.Pc2MigrationItems.ApplicableItems.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var pc2MigrationApplicableItem: Chargebee.Pc2MigrationApplicableItem

        public init(pc2MigrationApplicableItem: Chargebee.Pc2MigrationApplicableItem) {
            self.pc2MigrationApplicableItem = pc2MigrationApplicableItem
        }
    }
}
