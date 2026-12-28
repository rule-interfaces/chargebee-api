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

extension ChargebeeContracts5.ResourceMigrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RetrieveLatest: RetrieveLatest.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Request.GetQuery,
                _ headers: ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Request.GetHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Reply.Get
        }
    }
}

extension ChargebeeContracts5.ResourceMigrations.RetrieveLatest: HTTP.Interface {}

extension ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/resource_migrations/retrieve_latest"
        HTTP.Query.form(ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Request.GetQuery.self)
        HTTP.Header.record(ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts5.ResourceMigrations.RetrieveLatest {
    public enum Request {}
}

extension ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fromSite: String
        public let entityType: ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Request.GetQuery.EntityType
        public var entityId: String

        public init(fromSite: String, entityId: String) {
            self.fromSite = fromSite
            self.entityId = entityId
            self.entityType = .customer
        }

        private init(fromSite: String, entityType: ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Request.GetQuery.EntityType, entityId: String) {
            self.fromSite = fromSite
            self.entityType = entityType
            self.entityId = entityId
        }
    }
}

extension ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Request {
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

extension ChargebeeContracts5.ResourceMigrations.RetrieveLatest {
    public enum Reply {}
}

extension ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var resourceMigration: Chargebee.ResourceMigration

        public init(resourceMigration: Chargebee.ResourceMigration) {
            self.resourceMigration = resourceMigration
        }
    }
}

extension ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Request.GetQuery.EntityType {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Request.GetQuery {
    public enum EntityType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer
    }
}

extension ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Request.GetHeaders {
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

extension ChargebeeContracts5.ResourceMigrations.RetrieveLatest.Request.GetHeaders {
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
