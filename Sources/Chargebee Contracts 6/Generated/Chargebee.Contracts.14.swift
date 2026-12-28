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

extension ChargebeeContracts6.ItemPrices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApplicableItemPrices: ApplicableItemPrices.Interface, Sendable {
        public protocol Interface {
            func list(
                itemPriceId: String,
                _ query: ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListQuery,
                _ headers: ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Reply.List
        }
    }
}

extension ChargebeeContracts6.ItemPrices.ApplicableItemPrices: HTTP.Interface {}

extension ChargebeeContracts6.ItemPrices.ApplicableItemPrices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/item_prices"
        \.itemPriceId
        "applicable_item_prices"
        HTTP.Query.form(ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts6.ItemPrices.ApplicableItemPrices {
    public enum Request {}
}

extension ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var itemId: String?
        public var sortBy: ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListQuery.SortBy?

        public init(limit: Int32? = nil, offset: String? = nil, itemId: String? = nil, sortBy: ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListQuery.SortBy? = nil) {
            self.limit = limit
            self.offset = offset
            self.itemId = itemId
            self.sortBy = sortBy
        }
    }
}

extension ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request {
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

extension ChargebeeContracts6.ItemPrices.ApplicableItemPrices {
    public enum Reply {}
}

extension ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListQuery.SortBy.Asc {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListQuery.SortBy.Desc {
    public var description: String { rawValue }
}

extension ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListQuery.SortBy {
    public enum Asc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case id
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListQuery.SortBy {
    public enum Desc: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case id
        case updatedAt = "updated_at"
    }
}

extension ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListQuery {
    @Form(keys: .snake)
    public struct SortBy: Hashable, Sendable, Form.Coded {
        public var asc: ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListQuery.SortBy.Asc?
        public var desc: ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListQuery.SortBy.Desc?
        @Remaining
        public var additional: [String: String]

        public init(
            asc: ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListQuery.SortBy.Asc? = nil,
            desc: ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListQuery.SortBy.Desc? = nil,
            additional: [String: String] = [:]
        ) {
            self.asc = asc
            self.desc = desc
            self.additional = additional
        }
    }
}

extension ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListHeaders {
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

extension ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Request.ListHeaders {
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

extension ChargebeeContracts6.ItemPrices.ApplicableItemPrices.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var itemPrice: Chargebee.ItemPrice

        @inline(never)
        public init(itemPrice: Chargebee.ItemPrice) {
            self.itemPrice = itemPrice
        }
    }
}
