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

extension ChargebeeContracts5 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SiteMigrationDetails: SiteMigrationDetails.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery,
                _ headers: ChargebeeContracts5.SiteMigrationDetails.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.SiteMigrationDetails.Reply.List
        }
    }
}

extension ChargebeeContracts5.SiteMigrationDetails: HTTP.Interface {}

extension ChargebeeContracts5.SiteMigrationDetails.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/site_migration_details"
        HTTP.Query.form(ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts5.SiteMigrationDetails.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts5.SiteMigrationDetails {
    public enum Request {}
}

extension ChargebeeContracts5.SiteMigrationDetails.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var entityIdAtOtherSite: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityIdAtOtherSite?
        public var otherSiteName: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.OtherSiteName?
        public var entityId: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityId?
        public var entityType: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityType?
        public var status: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.Status?

        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            entityIdAtOtherSite: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityIdAtOtherSite? = nil,
            otherSiteName: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.OtherSiteName? = nil,
            entityId: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityId? = nil,
            entityType: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityType? = nil,
            status: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.Status? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.entityIdAtOtherSite = entityIdAtOtherSite
            self.otherSiteName = otherSiteName
            self.entityId = entityId
            self.entityType = entityType
            self.status = status
        }
    }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request {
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

extension ChargebeeContracts5.SiteMigrationDetails {
    public enum Reply {}
}

extension ChargebeeContracts5.SiteMigrationDetails.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts5.SiteMigrationDetails.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts5.SiteMigrationDetails.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityType.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityType.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityType.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer
        case subscription
        case invoice
        case creditNote = "credit_note"
        case transaction
        case order
    }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityType {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer
        case subscription
        case invoice
        case creditNote = "credit_note"
        case transaction
        case order
    }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityType {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer
        case subscription
        case invoice
        case creditNote = "credit_note"
        case transaction
        case order
    }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityType {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case customer
        case subscription
        case invoice
        case creditNote = "credit_note"
        case transaction
        case order
    }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case movedIn = "moved_in"
        case movedOut = "moved_out"
        case movingOut = "moving_out"
    }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case movedIn = "moved_in"
        case movedOut = "moved_out"
        case movingOut = "moving_out"
    }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case movedIn = "moved_in"
        case movedOut = "moved_out"
        case movingOut = "moving_out"
    }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case movedIn = "moved_in"
        case movedOut = "moved_out"
        case movingOut = "moving_out"
    }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery {
    @Form(keys: .snake)
    public struct EntityIdAtOtherSite: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery {
    @Form(keys: .snake)
    public struct OtherSiteName: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery {
    @Form(keys: .snake)
    public struct EntityId: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery {
    @Form(keys: .snake)
    public struct EntityType: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityType.Is?
        public var isNot: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityType.IsNot?
        public var `in`: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityType.In?
        public var notIn: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityType.NotIn?

        public init(
            is: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityType.Is? = nil,
            isNot: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityType.IsNot? = nil,
            in: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityType.In? = nil,
            notIn: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.EntityType.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.Status.Is?
        public var isNot: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.Status.IsNot?
        public var `in`: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.Status.In?
        public var notIn: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.Status.NotIn?

        public init(
            is: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.Status.Is? = nil,
            isNot: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.Status.IsNot? = nil,
            in: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.Status.In? = nil,
            notIn: ChargebeeContracts5.SiteMigrationDetails.Request.ListQuery.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListHeaders {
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

extension ChargebeeContracts5.SiteMigrationDetails.Request.ListHeaders {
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

extension ChargebeeContracts5.SiteMigrationDetails.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var siteMigrationDetail: Chargebee.SiteMigrationDetail

        public init(siteMigrationDetail: Chargebee.SiteMigrationDetail) {
            self.siteMigrationDetail = siteMigrationDetail
        }
    }
}
