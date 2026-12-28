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

extension ChargebeeContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GrantBlocks: GrantBlocks.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: ChargebeeContracts8.GrantBlocks.Request.ListQuery,
                _ headers: ChargebeeContracts8.GrantBlocks.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts8.GrantBlocks.Reply.List
        }
    }
}

extension ChargebeeContracts8.GrantBlocks: HTTP.Interface {}

extension ChargebeeContracts8.GrantBlocks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/grant_blocks"
        HTTP.Query.form(ChargebeeContracts8.GrantBlocks.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts8.GrantBlocks.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts8.GrantBlocks {
    public enum Request {}
}

extension ChargebeeContracts8.GrantBlocks.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var subscriptionId: ChargebeeContracts8.GrantBlocks.Request.ListQuery.SubscriptionId
        public var limit: Int32?
        public var offset: String?
        public var unitId: ChargebeeContracts8.GrantBlocks.Request.ListQuery.UnitId?
        public var accountType: ChargebeeContracts8.GrantBlocks.Request.ListQuery.AccountType?
        public var effectiveFrom: ChargebeeContracts8.GrantBlocks.Request.ListQuery.EffectiveFrom?
        public var expiresAt: ChargebeeContracts8.GrantBlocks.Request.ListQuery.ExpiresAt?
        public var createdAt: ChargebeeContracts8.GrantBlocks.Request.ListQuery.CreatedAt?
        public var sortBy: ChargebeeContracts8.GrantBlocks.Request.ListQuery.SortBy?

        public init(
            subscriptionId: ChargebeeContracts8.GrantBlocks.Request.ListQuery.SubscriptionId,
            limit: Int32? = nil,
            offset: String? = nil,
            unitId: ChargebeeContracts8.GrantBlocks.Request.ListQuery.UnitId? = nil,
            accountType: ChargebeeContracts8.GrantBlocks.Request.ListQuery.AccountType? = nil,
            effectiveFrom: ChargebeeContracts8.GrantBlocks.Request.ListQuery.EffectiveFrom? = nil,
            expiresAt: ChargebeeContracts8.GrantBlocks.Request.ListQuery.ExpiresAt? = nil,
            createdAt: ChargebeeContracts8.GrantBlocks.Request.ListQuery.CreatedAt? = nil,
            sortBy: ChargebeeContracts8.GrantBlocks.Request.ListQuery.SortBy? = nil
        ) {
            self.subscriptionId = subscriptionId
            self.limit = limit
            self.offset = offset
            self.unitId = unitId
            self.accountType = accountType
            self.effectiveFrom = effectiveFrom
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.sortBy = sortBy
        }
    }
}

extension ChargebeeContracts8.GrantBlocks.Request {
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

extension ChargebeeContracts8.GrantBlocks {
    public enum Reply {}
}

extension ChargebeeContracts8.GrantBlocks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts8.GrantBlocks.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts8.GrantBlocks.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts8.GrantBlocks.Request.ListQuery.AccountType.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts8.GrantBlocks.Request.ListQuery.AccountType {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case provisioned
        case overdraft
    }
}

extension ChargebeeContracts8.GrantBlocks.Request.ListQuery.SortBy.Asc {
    public var description: String { rawValue }
}

extension ChargebeeContracts8.GrantBlocks.Request.ListQuery.SortBy.Desc {
    public var description: String { rawValue }
}

extension ChargebeeContracts8.GrantBlocks.Request.ListQuery.SortBy {
    public enum Asc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case effectiveFrom = "effective_from"
        case expiresAt = "expires_at"
        case createdAt = "created_at"
    }
}

extension ChargebeeContracts8.GrantBlocks.Request.ListQuery.SortBy {
    public enum Desc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case effectiveFrom = "effective_from"
        case expiresAt = "expires_at"
        case createdAt = "created_at"
    }
}

extension ChargebeeContracts8.GrantBlocks.Request.ListQuery {
    @Form(keys: .snake)
    public struct SubscriptionId: Hashable, Sendable, Form.Coded {
        public var `is`: String?

        public init(is: String? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts8.GrantBlocks.Request.ListQuery {
    @Form(keys: .snake)
    public struct UnitId: Hashable, Sendable, Form.Coded {
        public var `is`: String?

        public init(is: String? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts8.GrantBlocks.Request.ListQuery {
    @Form(keys: .snake)
    public struct AccountType: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts8.GrantBlocks.Request.ListQuery.AccountType.Is?

        public init(is: ChargebeeContracts8.GrantBlocks.Request.ListQuery.AccountType.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts8.GrantBlocks.Request.ListQuery {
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

extension ChargebeeContracts8.GrantBlocks.Request.ListQuery {
    @Form(keys: .snake)
    public struct ExpiresAt: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts8.GrantBlocks.Request.ListQuery {
    @Form(keys: .snake)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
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

extension ChargebeeContracts8.GrantBlocks.Request.ListQuery {
    @Form(keys: .snake)
    public struct SortBy: Hashable, Sendable, Form.Coded {
        public var asc: ChargebeeContracts8.GrantBlocks.Request.ListQuery.SortBy.Asc?
        public var desc: ChargebeeContracts8.GrantBlocks.Request.ListQuery.SortBy.Desc?
        @Remaining
        public var additional: [String: String]

        public init(
            asc: ChargebeeContracts8.GrantBlocks.Request.ListQuery.SortBy.Asc? = nil,
            desc: ChargebeeContracts8.GrantBlocks.Request.ListQuery.SortBy.Desc? = nil,
            additional: [String: String] = [:]
        ) {
            self.asc = asc
            self.desc = desc
            self.additional = additional
        }
    }
}

extension ChargebeeContracts8.GrantBlocks.Request.ListHeaders {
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

extension ChargebeeContracts8.GrantBlocks.Request.ListHeaders {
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

extension ChargebeeContracts8.GrantBlocks.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var grantBlock: Chargebee.GrantBlock

        public init(grantBlock: Chargebee.GrantBlock) {
            self.grantBlock = grantBlock
        }
    }
}
