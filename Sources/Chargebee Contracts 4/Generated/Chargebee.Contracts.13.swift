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

extension ChargebeeContracts4.HostedPages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CollectNow: CollectNow.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts4.HostedPages.CollectNow.Request.CreateHeaders,
                _ request: ChargebeeContracts4.HostedPages.CollectNow.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.HostedPages.CollectNow.Reply.Create
        }
    }
}

extension ChargebeeContracts4.HostedPages.CollectNow: HTTP.Interface {}

extension ChargebeeContracts4.HostedPages.CollectNow.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/hosted_pages/collect_now"
        HTTP.Header.record(ChargebeeContracts4.HostedPages.CollectNow.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.HostedPages.CollectNow.Request.Create.self)
    }
}

extension ChargebeeContracts4.HostedPages.CollectNow {
    public enum Request {}
}

extension ChargebeeContracts4.HostedPages.CollectNow.Request {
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

extension ChargebeeContracts4.HostedPages.CollectNow.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var brandId: String?
        public var redirectUrl: String?
        public var currencyCode: String?
        public var paymentMethodSavePolicy: ChargebeeContracts4.HostedPages.CollectNow.Request.Create.PaymentMethodSavePolicy?
        public var customer: ChargebeeContracts4.HostedPages.CollectNow.Request.Create.Customer?
        public var card: ChargebeeContracts4.HostedPages.CollectNow.Request.Create.Card?

        public init(
            brandId: String? = nil,
            redirectUrl: String? = nil,
            currencyCode: String? = nil,
            paymentMethodSavePolicy: ChargebeeContracts4.HostedPages.CollectNow.Request.Create.PaymentMethodSavePolicy? = nil,
            customer: ChargebeeContracts4.HostedPages.CollectNow.Request.Create.Customer? = nil,
            card: ChargebeeContracts4.HostedPages.CollectNow.Request.Create.Card? = nil
        ) {
            self.brandId = brandId
            self.redirectUrl = redirectUrl
            self.currencyCode = currencyCode
            self.paymentMethodSavePolicy = paymentMethodSavePolicy
            self.customer = customer
            self.card = card
        }
    }
}

extension ChargebeeContracts4.HostedPages.CollectNow {
    public enum Reply {}
}

extension ChargebeeContracts4.HostedPages.CollectNow.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var hostedPage: Chargebee.HostedPage

        public init(hostedPage: Chargebee.HostedPage) {
            self.hostedPage = hostedPage
        }
    }
}

extension ChargebeeContracts4.HostedPages.CollectNow.Request.CreateHeaders {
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

extension ChargebeeContracts4.HostedPages.CollectNow.Request.CreateHeaders {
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

extension ChargebeeContracts4.HostedPages.CollectNow.Request.Create.PaymentMethodSavePolicy {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.HostedPages.CollectNow.Request.Create {
    public enum PaymentMethodSavePolicy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case always
        case ask
        case never
    }
}

extension ChargebeeContracts4.HostedPages.CollectNow.Request.Create {
    @Form(keys: .snake)
    public struct Customer: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension ChargebeeContracts4.HostedPages.CollectNow.Request.Create {
    @Form(keys: .snake)
    public struct Card: Hashable, Sendable, Form.Coded {
        public var gatewayAccountId: String?

        public init(gatewayAccountId: String? = nil) {
            self.gatewayAccountId = gatewayAccountId
        }
    }
}
