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

extension ChargebeeContracts7 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InAppSubscriptions: InAppSubscriptions.Interface, Sendable {
        public protocol Interface {
            func retrieve(
                inAppSubscriptionAppId: String,
                _ headers: ChargebeeContracts7.InAppSubscriptions.Request.RetrieveHeaders,
                _ request: ChargebeeContracts7.InAppSubscriptions.Request.Retrieve
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.InAppSubscriptions.Reply.Retrieve
            func importReceipt(
                inAppSubscriptionAppId: String,
                _ headers: ChargebeeContracts7.InAppSubscriptions.Request.ImportReceiptHeaders,
                _ request: ChargebeeContracts7.InAppSubscriptions.Request.ImportReceipt
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.InAppSubscriptions.Reply.ImportReceipt
            func importSubscription(
                inAppSubscriptionAppId: String,
                _ headers: ChargebeeContracts7.InAppSubscriptions.Request.ImportSubscriptionHeaders,
                _ request: ChargebeeContracts7.InAppSubscriptions.Request.ImportSubscription
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.InAppSubscriptions.Reply.ImportSubscription
            func processPurchaseCommand(
                inAppSubscriptionAppId: String,
                _ headers: ChargebeeContracts7.InAppSubscriptions.Request.ProcessPurchaseCommandHeaders,
                _ request: ChargebeeContracts7.InAppSubscriptions.Request.ProcessPurchaseCommand
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.InAppSubscriptions.Reply.ProcessPurchaseCommand
        }
    }
}

extension ChargebeeContracts7.InAppSubscriptions: HTTP.Interface {}

extension ChargebeeContracts7.InAppSubscriptions.Retrieve: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/in_app_subscriptions"
        \.inAppSubscriptionAppId
        "retrieve"
        HTTP.Header.record(ChargebeeContracts7.InAppSubscriptions.Request.RetrieveHeaders.self)
        HTTP.Body.form(ChargebeeContracts7.InAppSubscriptions.Request.Retrieve.self)
    }
}

extension ChargebeeContracts7.InAppSubscriptions.ImportReceipt: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/in_app_subscriptions"
        \.inAppSubscriptionAppId
        "import_receipt"
        HTTP.Header.record(ChargebeeContracts7.InAppSubscriptions.Request.ImportReceiptHeaders.self)
        HTTP.Body.form(ChargebeeContracts7.InAppSubscriptions.Request.ImportReceipt.self)
    }
}

extension ChargebeeContracts7.InAppSubscriptions.ImportSubscription: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/in_app_subscriptions"
        \.inAppSubscriptionAppId
        "import_subscription"
        HTTP.Header.record(ChargebeeContracts7.InAppSubscriptions.Request.ImportSubscriptionHeaders.self)
        HTTP.Body.form(ChargebeeContracts7.InAppSubscriptions.Request.ImportSubscription.self)
    }
}

extension ChargebeeContracts7.InAppSubscriptions.ProcessPurchaseCommand: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/in_app_subscriptions"
        \.inAppSubscriptionAppId
        "process_purchase_command"
        HTTP.Header.record(ChargebeeContracts7.InAppSubscriptions.Request.ProcessPurchaseCommandHeaders.self)
        HTTP.Body.form(ChargebeeContracts7.InAppSubscriptions.Request.ProcessPurchaseCommand.self)
    }
}

extension ChargebeeContracts7.InAppSubscriptions {
    public enum Request {}
}

extension ChargebeeContracts7.InAppSubscriptions.Request {
    public struct RetrieveHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts7.InAppSubscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Retrieve: Hashable, Sendable, Form.Coded {
        public var receipt: String

        public init(receipt: String) {
            self.receipt = receipt
        }
    }
}

extension ChargebeeContracts7.InAppSubscriptions.Request {
    public struct ImportReceiptHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts7.InAppSubscriptions.Request {
    @Form(keys: .snake)
    public struct ImportReceipt: Hashable, Sendable, Form.Coded {
        public var receipt: String
        public var product: ChargebeeContracts7.InAppSubscriptions.Request.ImportReceipt.Product?
        public var customer: ChargebeeContracts7.InAppSubscriptions.Request.ImportReceipt.Customer?

        public init(
            receipt: String,
            product: ChargebeeContracts7.InAppSubscriptions.Request.ImportReceipt.Product? = nil,
            customer: ChargebeeContracts7.InAppSubscriptions.Request.ImportReceipt.Customer? = nil
        ) {
            self.receipt = receipt
            self.product = product
            self.customer = customer
        }
    }
}

extension ChargebeeContracts7.InAppSubscriptions.Request {
    public struct ImportSubscriptionHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts7.InAppSubscriptions.Request {
    @Form(keys: .snake)
    public struct ImportSubscription: Hashable, Sendable, Form.Coded {
        public var subscription: ChargebeeContracts7.InAppSubscriptions.Request.ImportSubscription.Subscription?
        public var customer: ChargebeeContracts7.InAppSubscriptions.Request.ImportSubscription.Customer?

        public init(
            subscription: ChargebeeContracts7.InAppSubscriptions.Request.ImportSubscription.Subscription? = nil,
            customer: ChargebeeContracts7.InAppSubscriptions.Request.ImportSubscription.Customer? = nil
        ) {
            self.subscription = subscription
            self.customer = customer
        }
    }
}

extension ChargebeeContracts7.InAppSubscriptions.Request {
    public struct ProcessPurchaseCommandHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension ChargebeeContracts7.InAppSubscriptions.Request {
    @Form(keys: .snake)
    public struct ProcessPurchaseCommand: Hashable, Sendable, Form.Coded {
        public var receipt: String
        public var product: ChargebeeContracts7.InAppSubscriptions.Request.ProcessPurchaseCommand.Product?
        public var customer: ChargebeeContracts7.InAppSubscriptions.Request.ProcessPurchaseCommand.Customer?

        public init(
            receipt: String,
            product: ChargebeeContracts7.InAppSubscriptions.Request.ProcessPurchaseCommand.Product? = nil,
            customer: ChargebeeContracts7.InAppSubscriptions.Request.ProcessPurchaseCommand.Customer? = nil
        ) {
            self.receipt = receipt
            self.product = product
            self.customer = customer
        }
    }
}

extension ChargebeeContracts7.InAppSubscriptions {
    public enum Reply {}
}

extension ChargebeeContracts7.InAppSubscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retrieve: Hashable, Sendable, JSON.Coded {
        public var inAppSubscriptions: [Chargebee.InAppSubscription]

        public init(inAppSubscriptions: [Chargebee.InAppSubscription]) {
            self.inAppSubscriptions = inAppSubscriptions
        }
    }
}

extension ChargebeeContracts7.InAppSubscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportReceipt: Hashable, Sendable, JSON.Coded {
        public var inAppSubscriptions: [Chargebee.InAppSubscription]

        public init(inAppSubscriptions: [Chargebee.InAppSubscription]) {
            self.inAppSubscriptions = inAppSubscriptions
        }
    }
}

extension ChargebeeContracts7.InAppSubscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportSubscription: Hashable, Sendable, JSON.Coded {
        public var inAppSubscription: Chargebee.InAppSubscription

        public init(inAppSubscription: Chargebee.InAppSubscription) {
            self.inAppSubscription = inAppSubscription
        }
    }
}

extension ChargebeeContracts7.InAppSubscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessPurchaseCommand: Hashable, Sendable, JSON.Coded {
        public var inAppSubscription: Chargebee.InAppSubscription

        public init(inAppSubscription: Chargebee.InAppSubscription) {
            self.inAppSubscription = inAppSubscription
        }
    }
}

extension ChargebeeContracts7.InAppSubscriptions.Request.RetrieveHeaders {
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

extension ChargebeeContracts7.InAppSubscriptions.Request.RetrieveHeaders {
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

extension ChargebeeContracts7.InAppSubscriptions.Request.ImportReceiptHeaders {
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

extension ChargebeeContracts7.InAppSubscriptions.Request.ImportReceiptHeaders {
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

extension ChargebeeContracts7.InAppSubscriptions.Request.ImportReceipt {
    @Form(keys: .snake)
    public struct Product: Hashable, Sendable, Form.Coded {
        public var currencyCode: String

        public init(currencyCode: String) {
            self.currencyCode = currencyCode
        }
    }
}

extension ChargebeeContracts7.InAppSubscriptions.Request.ImportReceipt {
    @Form(keys: .snake)
    public struct Customer: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.email = email
        }
    }
}

extension ChargebeeContracts7.InAppSubscriptions.Request.ImportSubscriptionHeaders {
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

extension ChargebeeContracts7.InAppSubscriptions.Request.ImportSubscriptionHeaders {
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

extension ChargebeeContracts7.InAppSubscriptions.Request.ImportSubscription {
    @Form(keys: .snake)
    public struct Subscription: Hashable, Sendable, Form.Coded {
        public var id: String
        public var startedAt: Int64
        public var termStart: Int64
        public var termEnd: Int64
        public var productId: String
        public var currencyCode: String
        public var transactionId: String
        public var isTrial: Bool?

        public init(id: String, startedAt: Int64, termStart: Int64, termEnd: Int64, productId: String, currencyCode: String, transactionId: String, isTrial: Bool? = nil) {
            self.id = id
            self.startedAt = startedAt
            self.termStart = termStart
            self.termEnd = termEnd
            self.productId = productId
            self.currencyCode = currencyCode
            self.transactionId = transactionId
            self.isTrial = isTrial
        }
    }
}

extension ChargebeeContracts7.InAppSubscriptions.Request.ImportSubscription {
    @Form(keys: .snake)
    public struct Customer: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String? = nil, email: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.email = email
        }
    }
}

extension ChargebeeContracts7.InAppSubscriptions.Request.ProcessPurchaseCommandHeaders {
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

extension ChargebeeContracts7.InAppSubscriptions.Request.ProcessPurchaseCommandHeaders {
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

extension ChargebeeContracts7.InAppSubscriptions.Request.ProcessPurchaseCommand {
    @Form(keys: .snake)
    public struct Product: Hashable, Sendable, Form.Coded {
        public var id: String
        public var currencyCode: String
        public var price: Int32
        public var name: String?
        public var priceInDecimal: String?
        public var period: String?
        public var periodUnit: String?

        public init(id: String, currencyCode: String, price: Int32, name: String? = nil, priceInDecimal: String? = nil, period: String? = nil, periodUnit: String? = nil) {
            self.id = id
            self.currencyCode = currencyCode
            self.price = price
            self.name = name
            self.priceInDecimal = priceInDecimal
            self.period = period
            self.periodUnit = periodUnit
        }
    }
}

extension ChargebeeContracts7.InAppSubscriptions.Request.ProcessPurchaseCommand {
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
