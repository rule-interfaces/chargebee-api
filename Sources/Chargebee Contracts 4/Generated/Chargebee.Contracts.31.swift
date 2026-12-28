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

extension ChargebeeContracts4.Quotes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct QuoteEntitlements: QuoteEntitlements.Interface, Sendable {
        public protocol Interface {
            func list(
                quoteId: String,
                _ query: ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListQuery,
                _ headers: ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Quotes.QuoteEntitlements.Reply.List
        }
    }
}

extension ChargebeeContracts4.Quotes.QuoteEntitlements: HTTP.Interface {}

extension ChargebeeContracts4.Quotes.QuoteEntitlements.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/quotes"
        \.quoteId
        "quote_entitlements"
        HTTP.Query.form(ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts4.Quotes.QuoteEntitlements {
    public enum Request {}
}

extension ChargebeeContracts4.Quotes.QuoteEntitlements.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int32?
        public var offset: String?
        public var entityId: ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListQuery.EntityId?
        public var startDate: ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListQuery.StartDate?
        public var endDate: ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListQuery.EndDate?

        public init(
            limit: Int32? = nil,
            offset: String? = nil,
            entityId: ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListQuery.EntityId? = nil,
            startDate: ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListQuery.StartDate? = nil,
            endDate: ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListQuery.EndDate? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.entityId = entityId
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

extension ChargebeeContracts4.Quotes.QuoteEntitlements.Request {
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

extension ChargebeeContracts4.Quotes.QuoteEntitlements {
    public enum Reply {}
}

extension ChargebeeContracts4.Quotes.QuoteEntitlements.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts4.Quotes.QuoteEntitlements.Reply.List.ListValue]
        public var nextOffset: String?

        public init(list: [ChargebeeContracts4.Quotes.QuoteEntitlements.Reply.List.ListValue], nextOffset: String? = nil) {
            self.list = list
            self.nextOffset = nextOffset
        }
    }
}

extension ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListQuery {
    @Form(keys: .snake)
    public struct EntityId: Hashable, Sendable, Form.Coded {
        public var `is`: String?

        public init(is: String? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListQuery {
    @Form(keys: .snake)
    public struct StartDate: Hashable, Sendable, Form.Coded {
        public var on: String?

        public init(on: String? = nil) {
            self.on = on
        }
    }
}

extension ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListQuery {
    @Form(keys: .snake)
    public struct EndDate: Hashable, Sendable, Form.Coded {
        public var on: String?

        public init(on: String? = nil) {
            self.on = on
        }
    }
}

extension ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListHeaders {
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

extension ChargebeeContracts4.Quotes.QuoteEntitlements.Request.ListHeaders {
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

extension ChargebeeContracts4.Quotes.QuoteEntitlements.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var quoteEntitlement: Chargebee.QuoteEntitlement

        public init(quoteEntitlement: Chargebee.QuoteEntitlement) {
            self.quoteEntitlement = quoteEntitlement
        }
    }
}
