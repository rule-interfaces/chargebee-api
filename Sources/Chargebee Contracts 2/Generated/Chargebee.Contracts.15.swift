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

extension ChargebeeContracts2.PaymentSources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CreateCard: CreateCard.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts2.PaymentSources.CreateCard.Request.CreateHeaders,
                _ request: ChargebeeContracts2.PaymentSources.CreateCard.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts2.PaymentSources.CreateCard.Reply.Create
        }
    }
}

extension ChargebeeContracts2.PaymentSources.CreateCard: HTTP.Interface {}

extension ChargebeeContracts2.PaymentSources.CreateCard.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/payment_sources/create_card"
        HTTP.Header.record(ChargebeeContracts2.PaymentSources.CreateCard.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts2.PaymentSources.CreateCard.Request.Create.self)
    }
}

extension ChargebeeContracts2.PaymentSources.CreateCard {
    public enum Request {}
}

extension ChargebeeContracts2.PaymentSources.CreateCard.Request {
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

extension ChargebeeContracts2.PaymentSources.CreateCard.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var customerId: String
        public var replacePrimaryPaymentSource: Bool?
        public var card: ChargebeeContracts2.PaymentSources.CreateCard.Request.Create.Card?

        public init(customerId: String, replacePrimaryPaymentSource: Bool? = nil, card: ChargebeeContracts2.PaymentSources.CreateCard.Request.Create.Card? = nil) {
            self.customerId = customerId
            self.replacePrimaryPaymentSource = replacePrimaryPaymentSource
            self.card = card
        }
    }
}

extension ChargebeeContracts2.PaymentSources.CreateCard {
    public enum Reply {}
}

extension ChargebeeContracts2.PaymentSources.CreateCard.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var customer: Chargebee.Customer
        public var paymentSource: Chargebee.PaymentSource

        @inline(never)
        public init(customer: Chargebee.Customer, paymentSource: Chargebee.PaymentSource) {
            self.customer = customer
            self.paymentSource = paymentSource
        }
    }
}

extension ChargebeeContracts2.PaymentSources.CreateCard.Request.CreateHeaders {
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

extension ChargebeeContracts2.PaymentSources.CreateCard.Request.CreateHeaders {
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

extension ChargebeeContracts2.PaymentSources.CreateCard.Request.Create.Card.PreferredScheme {
    public var description: String { rawValue }
}

extension ChargebeeContracts2.PaymentSources.CreateCard.Request.Create.Card {
    public enum PreferredScheme: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cartesBancaires = "cartes_bancaires"
        case mastercard
        case visa
        case dankort
    }
}

extension ChargebeeContracts2.PaymentSources.CreateCard.Request.Create {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var number: String
        public var expiryMonth: Int32
        public var expiryYear: Int32
        public var gatewayAccountId: String?
        public var firstName: String?
        public var lastName: String?
        public var cvv: String?
        public var preferredScheme: ChargebeeContracts2.PaymentSources.CreateCard.Request.Create.Card.PreferredScheme?
        public var billingAddr1: String?
        public var billingAddr2: String?
        public var billingCity: String?
        public var billingStateCode: String?
        public var billingState: String?
        public var billingZip: String?
        public var billingCountry: String?
        public var additionalInformation: String?

        public init(
            number: String,
            expiryMonth: Int32,
            expiryYear: Int32,
            gatewayAccountId: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            cvv: String? = nil,
            preferredScheme: ChargebeeContracts2.PaymentSources.CreateCard.Request.Create.Card.PreferredScheme? = nil,
            billingAddr1: String? = nil,
            billingAddr2: String? = nil,
            billingCity: String? = nil,
            billingStateCode: String? = nil,
            billingState: String? = nil,
            billingZip: String? = nil,
            billingCountry: String? = nil,
            additionalInformation: String? = nil
        ) {
            self.number = number
            self.expiryMonth = expiryMonth
            self.expiryYear = expiryYear
            self.gatewayAccountId = gatewayAccountId
            self.firstName = firstName
            self.lastName = lastName
            self.cvv = cvv
            self.preferredScheme = preferredScheme
            self.billingAddr1 = billingAddr1
            self.billingAddr2 = billingAddr2
            self.billingCity = billingCity
            self.billingStateCode = billingStateCode
            self.billingState = billingState
            self.billingZip = billingZip
            self.billingCountry = billingCountry
            self.additionalInformation = additionalInformation
        }
    }
}
