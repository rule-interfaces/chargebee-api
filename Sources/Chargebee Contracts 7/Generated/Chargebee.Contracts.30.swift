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

extension ChargebeeContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RecordedPurchases: RecordedPurchases.Interface, Sendable {
        public protocol Interface {
            func get(recordedPurchaseId: String, _ headers: ChargebeeContracts7.RecordedPurchases.Request.GetHeaders) async throws(Chargebee.Failure) -> ChargebeeContracts7.RecordedPurchases.Reply.Get
            func create(
                _ headers: ChargebeeContracts7.RecordedPurchases.Request.CreateHeaders,
                _ request: ChargebeeContracts7.RecordedPurchases.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.RecordedPurchases.Reply.Create
        }
    }
}

extension ChargebeeContracts7.RecordedPurchases: HTTP.Interface {}

extension ChargebeeContracts7.RecordedPurchases.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/recorded_purchases"
        \.recordedPurchaseId
        HTTP.Header.record(ChargebeeContracts7.RecordedPurchases.Request.GetHeaders.self)
    }
}

extension ChargebeeContracts7.RecordedPurchases.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/recorded_purchases"
        HTTP.Header.record(ChargebeeContracts7.RecordedPurchases.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts7.RecordedPurchases.Request.Create.self)
    }
}

extension ChargebeeContracts7.RecordedPurchases {
    public enum Request {}
}

extension ChargebeeContracts7.RecordedPurchases.Request {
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

extension ChargebeeContracts7.RecordedPurchases.Request {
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

extension ChargebeeContracts7.RecordedPurchases.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var appId: String
        public var customer: ChargebeeContracts7.RecordedPurchases.Request.Create.Customer?
        public var appleAppStore: ChargebeeContracts7.RecordedPurchases.Request.Create.AppleAppStore?
        public var googlePlayStore: ChargebeeContracts7.RecordedPurchases.Request.Create.GooglePlayStore?
        public var omnichannelSubscription: ChargebeeContracts7.RecordedPurchases.Request.Create.OmnichannelSubscription?

        public init(
            appId: String,
            customer: ChargebeeContracts7.RecordedPurchases.Request.Create.Customer? = nil,
            appleAppStore: ChargebeeContracts7.RecordedPurchases.Request.Create.AppleAppStore? = nil,
            googlePlayStore: ChargebeeContracts7.RecordedPurchases.Request.Create.GooglePlayStore? = nil,
            omnichannelSubscription: ChargebeeContracts7.RecordedPurchases.Request.Create.OmnichannelSubscription? = nil
        ) {
            self.appId = appId
            self.customer = customer
            self.appleAppStore = appleAppStore
            self.googlePlayStore = googlePlayStore
            self.omnichannelSubscription = omnichannelSubscription
        }
    }
}

extension ChargebeeContracts7.RecordedPurchases {
    public enum Reply {}
}

extension ChargebeeContracts7.RecordedPurchases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var recordedPurchase: Chargebee.RecordedPurchase

        public init(recordedPurchase: Chargebee.RecordedPurchase) {
            self.recordedPurchase = recordedPurchase
        }
    }
}

extension ChargebeeContracts7.RecordedPurchases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var recordedPurchase: Chargebee.RecordedPurchase
        public var customer: Chargebee.Customer

        @inline(never)
        public init(recordedPurchase: Chargebee.RecordedPurchase, customer: Chargebee.Customer) {
            self.recordedPurchase = recordedPurchase
            self.customer = customer
        }
    }
}

extension ChargebeeContracts7.RecordedPurchases.Request.GetHeaders {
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

extension ChargebeeContracts7.RecordedPurchases.Request.GetHeaders {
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

extension ChargebeeContracts7.RecordedPurchases.Request.CreateHeaders {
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

extension ChargebeeContracts7.RecordedPurchases.Request.CreateHeaders {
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

extension ChargebeeContracts7.RecordedPurchases.Request.Create {
    @Form(keys: .snake)
    public struct Customer: Hashable, Sendable, Form.Coded {
        public var id: String
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var firstName: String?
        public var lastName: String?

        public init(id: String, email: Coder::Coder.Text<Email::Email.Address>? = nil, firstName: String? = nil, lastName: String? = nil) {
            self.id = id
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}

extension ChargebeeContracts7.RecordedPurchases.Request.Create {
    @Form(keys: .snake)
    public struct AppleAppStore: Hashable, Sendable, Form.Coded {
        public var transactionId: String?
        public var receipt: String?
        public var productId: String?

        public init(transactionId: String? = nil, receipt: String? = nil, productId: String? = nil) {
            self.transactionId = transactionId
            self.receipt = receipt
            self.productId = productId
        }
    }
}

extension ChargebeeContracts7.RecordedPurchases.Request.Create {
    @Form(keys: .snake)
    public struct GooglePlayStore: Hashable, Sendable, Form.Coded {
        public var purchaseToken: String?
        public var productId: String?
        public var orderId: String?

        public init(purchaseToken: String? = nil, productId: String? = nil, orderId: String? = nil) {
            self.purchaseToken = purchaseToken
            self.productId = productId
            self.orderId = orderId
        }
    }
}

extension ChargebeeContracts7.RecordedPurchases.Request.Create {
    @Form(keys: .snake)
    public struct OmnichannelSubscription: Hashable, Sendable, Form.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}
