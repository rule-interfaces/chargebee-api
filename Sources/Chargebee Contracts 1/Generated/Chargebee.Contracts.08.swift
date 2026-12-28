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

extension ChargebeeContracts1.Subscriptions.SubscriptionEntitlements {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SetAvailability: SetAvailability.Interface, Sendable {
        public protocol Interface {
            func create(
                subscriptionId: String,
                _ headers: ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Request.CreateHeaders,
                _ request: ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Reply.Create
        }
    }
}

extension ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability: HTTP.Interface {}

extension ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/subscriptions"
        \.subscriptionId
        "subscription_entitlements/set_availability"
        HTTP.Header.record(ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Request.Create.self)
    }
}

extension ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability {
    public enum Request {}
}

extension ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Request {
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

extension ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var isEnabled: Bool
        public var subscriptionEntitlements: ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Request.Create.SubscriptionEntitlements?

        public init(isEnabled: Bool, subscriptionEntitlements: ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Request.Create.SubscriptionEntitlements? = nil) {
            self.isEnabled = isEnabled
            self.subscriptionEntitlements = subscriptionEntitlements
        }
    }
}

extension ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability {
    public enum Reply {}
}

extension ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Reply.Create.List]

        public init(list: [ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Reply.Create.List]) {
            self.list = list
        }
    }
}

extension ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Request.CreateHeaders {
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

extension ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Request.CreateHeaders {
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

extension ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Request.Create {
    @Form(keys: .snake)
    public struct SubscriptionEntitlements: Hashable, Sendable, Form.Coded {
        public var featureId: [String]

        public init(featureId: [String]) {
            self.featureId = featureId
        }
    }
}

extension ChargebeeContracts1.Subscriptions.SubscriptionEntitlements.SetAvailability.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var subscriptionEntitlement: Chargebee.SubscriptionEntitlement

        public init(subscriptionEntitlement: Chargebee.SubscriptionEntitlement) {
            self.subscriptionEntitlement = subscriptionEntitlement
        }
    }
}
