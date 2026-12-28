public import Chargebee_Types
public import Chargebee_Types_1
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

extension ChargebeeContracts8 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PersonalizedOffers: PersonalizedOffers.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts8.PersonalizedOffers.Request.CreateHeaders,
                _ request: ChargebeeContracts8.PersonalizedOffers.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts8.PersonalizedOffers.Reply.Create
        }
    }
}

extension ChargebeeContracts8.PersonalizedOffers: HTTP.Interface {}

extension ChargebeeContracts8.PersonalizedOffers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/personalized_offers"
        HTTP.Header.record(ChargebeeContracts8.PersonalizedOffers.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts8.PersonalizedOffers.Request.Create.self)
        HTTP.Target.Host("{site}.grow.chargebee.com", from: "{site}.chargebee.com")
    }
}

extension ChargebeeContracts8.PersonalizedOffers {
    public enum Request {}
}

extension ChargebeeContracts8.PersonalizedOffers.Request {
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

extension ChargebeeContracts8.PersonalizedOffers.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var customerId: String
        public var firstName: String?
        public var lastName: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var roles: [String]?
        public var externalUserId: String?
        public var subscriptionId: String?
        public var custom: Chargebee.Encoded<JSON>?
        public var requestContext: ChargebeeContracts8.PersonalizedOffers.Request.Create.RequestContext?

        public init(
            customerId: String,
            firstName: String? = nil,
            lastName: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            roles: [String]? = nil,
            externalUserId: String? = nil,
            subscriptionId: String? = nil,
            custom: Chargebee.Encoded<JSON>? = nil,
            requestContext: ChargebeeContracts8.PersonalizedOffers.Request.Create.RequestContext? = nil
        ) {
            self.customerId = customerId
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.roles = roles
            self.externalUserId = externalUserId
            self.subscriptionId = subscriptionId
            self.custom = custom
            self.requestContext = requestContext
        }
    }
}

extension ChargebeeContracts8.PersonalizedOffers {
    public enum Reply {}
}

extension ChargebeeContracts8.PersonalizedOffers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var personalizedOffers: [Chargebee.PersonalizedOffer]
        public var expiresAt: Int64
        public var brand: Chargebee.Brand?

        public init(personalizedOffers: [Chargebee.PersonalizedOffer], expiresAt: Int64, brand: Chargebee.Brand? = nil) {
            self.personalizedOffers = personalizedOffers
            self.expiresAt = expiresAt
            self.brand = brand
        }
    }
}

extension ChargebeeContracts8.PersonalizedOffers.Request.CreateHeaders {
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

extension ChargebeeContracts8.PersonalizedOffers.Request.CreateHeaders {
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

extension ChargebeeContracts8.PersonalizedOffers.Request.Create {
    @Form(keys: .snake)
    public struct RequestContext: Hashable, Sendable, Form.Coded {
        public var userAgent: String?
        public var locale: String?
        public var timezone: String?
        public var url: String?
        public var referrerUrl: String?

        public init(userAgent: String? = nil, locale: String? = nil, timezone: String? = nil, url: String? = nil, referrerUrl: String? = nil) {
            self.userAgent = userAgent
            self.locale = locale
            self.timezone = timezone
            self.url = url
            self.referrerUrl = referrerUrl
        }
    }
}
