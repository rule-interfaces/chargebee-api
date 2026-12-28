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
    public struct NonSubscriptions: NonSubscriptions.Interface, Sendable {
        public protocol Interface {
            func oneTimePurchase(
                nonSubscriptionAppId: String,
                _ headers: ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchaseHeaders,
                _ request: ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchase
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.NonSubscriptions.Reply.OneTimePurchase
        }
    }
}

extension ChargebeeContracts7.NonSubscriptions: HTTP.Interface {}

extension ChargebeeContracts7.NonSubscriptions.OneTimePurchase: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/non_subscriptions"
        \.nonSubscriptionAppId
        "one_time_purchase"
        HTTP.Header.record(ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchaseHeaders.self)
        HTTP.Body.form(ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchase.self)
    }
}

extension ChargebeeContracts7.NonSubscriptions {
    public enum Request {}
}

extension ChargebeeContracts7.NonSubscriptions.Request {
    public struct OneTimePurchaseHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts7.NonSubscriptions.Request {
    @Form(keys: .snake)
    public struct OneTimePurchase: Hashable, Sendable, Form.Coded {
        public var receipt: String
        public var product: ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchase.Product?
        public var customer: ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchase.Customer?

        public init(
            receipt: String,
            product: ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchase.Product? = nil,
            customer: ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchase.Customer? = nil
        ) {
            self.receipt = receipt
            self.product = product
            self.customer = customer
        }
    }
}

extension ChargebeeContracts7.NonSubscriptions {
    public enum Reply {}
}

extension ChargebeeContracts7.NonSubscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OneTimePurchase: Hashable, Sendable, JSON.Coded {
        public var nonSubscription: Chargebee.NonSubscription

        public init(nonSubscription: Chargebee.NonSubscription) {
            self.nonSubscription = nonSubscription
        }
    }
}

extension ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchaseHeaders {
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

extension ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchaseHeaders {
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

extension ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchase.Product.TypeValue {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchase.Product {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case consumable
        case nonConsumable = "non_consumable"
        case nonRenewingSubscription = "non_renewing_subscription"
    }
}

extension ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchase {
    @Form(keys: .snake)
    public struct Product: Hashable, Sendable, Form.Coded {
        public var id: String
        public var currencyCode: String
        public var price: Int32
        public var type: ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchase.Product.TypeValue
        public var name: String?
        public var priceInDecimal: String?

        public init(
            id: String,
            currencyCode: String,
            price: Int32,
            type: ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchase.Product.TypeValue,
            name: String? = nil,
            priceInDecimal: String? = nil
        ) {
            self.id = id
            self.currencyCode = currencyCode
            self.price = price
            self.type = type
            self.name = name
            self.priceInDecimal = priceInDecimal
        }
    }
}

extension ChargebeeContracts7.NonSubscriptions.Request.OneTimePurchase {
    @Form(keys: .snake)
    public struct Customer: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var firstName: String?
        public var lastName: String?

        public init(id: String? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil, firstName: String? = nil, lastName: String? = nil) {
            self.id = id
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}
