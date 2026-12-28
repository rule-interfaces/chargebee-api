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
    public struct Preferences: Preferences.Interface, Sendable {
        public protocol Interface {
            var definitions: ChargebeeContracts7.Preferences.Definitions { get }
            func list(
                _ query: ChargebeeContracts7.Preferences.Request.ListQuery,
                _ headers: ChargebeeContracts7.Preferences.Request.ListHeaders
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Preferences.Reply.List
            func create(
                _ headers: ChargebeeContracts7.Preferences.Request.CreateHeaders,
                _ request: ChargebeeContracts7.Preferences.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts7.Preferences.Reply.Create
        }
    }
}

extension ChargebeeContracts7.Preferences: HTTP.Interface {}

extension ChargebeeContracts7.Preferences.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/preferences"
        HTTP.Query.form(ChargebeeContracts7.Preferences.Request.ListQuery.self)
        HTTP.Header.record(ChargebeeContracts7.Preferences.Request.ListHeaders.self)
    }
}

extension ChargebeeContracts7.Preferences.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/preferences"
        HTTP.Header.record(ChargebeeContracts7.Preferences.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts7.Preferences.Request.Create.self)
    }
}

extension ChargebeeContracts7.Preferences {
    public enum Request {}
}

extension ChargebeeContracts7.Preferences.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var preferenceGroup: ChargebeeContracts7.Preferences.Request.ListQuery.PreferenceGroup

        public init(preferenceGroup: ChargebeeContracts7.Preferences.Request.ListQuery.PreferenceGroup) {
            self.preferenceGroup = preferenceGroup
        }
    }
}

extension ChargebeeContracts7.Preferences.Request {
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

extension ChargebeeContracts7.Preferences.Request {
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

extension ChargebeeContracts7.Preferences.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var preferences: ChargebeeContracts7.Preferences.Request.Create.Preferences?

        public init(preferences: ChargebeeContracts7.Preferences.Request.Create.Preferences? = nil) {
            self.preferences = preferences
        }
    }
}

extension ChargebeeContracts7.Preferences {
    public enum Reply {}
}

extension ChargebeeContracts7.Preferences.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts7.Preferences.Reply.List.ListValue]

        public init(list: [ChargebeeContracts7.Preferences.Reply.List.ListValue]) {
            self.list = list
        }
    }
}

extension ChargebeeContracts7.Preferences.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var list: [ChargebeeContracts7.Preferences.Reply.Create.List]

        public init(list: [ChargebeeContracts7.Preferences.Reply.Create.List]) {
            self.list = list
        }
    }
}

extension ChargebeeContracts7.Preferences.Request.ListQuery.PreferenceGroup.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Preferences.Request.ListQuery.PreferenceGroup.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts7.Preferences.Request.ListQuery.PreferenceGroup {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case unbilledCharges = "unbilled_charges"
        case updateSubscriptions = "update_subscriptions"
        case backdatingSubscriptionsAndInvoices = "backdating_subscriptions_and_invoices"
        case subscriptionReactivation = "subscription_reactivation"
        case trialEndActions = "trial_end_actions"
        case flexibleMonthlyRecurringRevenue = "flexible_monthly_recurring_revenue"
        case pauseSubscription = "pause_subscription"
        case subCancelation = "sub_cancelation"
        case giftSubscription = "gift_subscription"
        case accountHierarchy = "account_hierarchy"
        case billingCouponPreferences = "billing_coupon_preferences"
        case priceOverride = "price_override"
        case contractTerms = "contract_terms"
        case consolidatedInvoicing = "consolidated_invoicing"
        case advancedInvoices = "advanced_invoices"
        case autoAdjustLowAmountDueInvoices = "auto_adjust_low_amount_due_invoices"
    }
}

extension ChargebeeContracts7.Preferences.Request.ListQuery.PreferenceGroup {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case unbilledCharges = "unbilled_charges"
        case updateSubscriptions = "update_subscriptions"
        case backdatingSubscriptionsAndInvoices = "backdating_subscriptions_and_invoices"
        case subscriptionReactivation = "subscription_reactivation"
        case trialEndActions = "trial_end_actions"
        case flexibleMonthlyRecurringRevenue = "flexible_monthly_recurring_revenue"
        case pauseSubscription = "pause_subscription"
        case subCancelation = "sub_cancelation"
        case giftSubscription = "gift_subscription"
        case accountHierarchy = "account_hierarchy"
        case billingCouponPreferences = "billing_coupon_preferences"
        case priceOverride = "price_override"
        case contractTerms = "contract_terms"
        case consolidatedInvoicing = "consolidated_invoicing"
        case advancedInvoices = "advanced_invoices"
        case autoAdjustLowAmountDueInvoices = "auto_adjust_low_amount_due_invoices"
    }
}

extension ChargebeeContracts7.Preferences.Request.ListQuery {
    @Form(keys: .snake)
    public struct PreferenceGroup: Hashable, Sendable, Form.Coded {
        public var `in`: ChargebeeContracts7.Preferences.Request.ListQuery.PreferenceGroup.In?
        public var `is`: ChargebeeContracts7.Preferences.Request.ListQuery.PreferenceGroup.Is?

        public init(in: ChargebeeContracts7.Preferences.Request.ListQuery.PreferenceGroup.In? = nil, is: ChargebeeContracts7.Preferences.Request.ListQuery.PreferenceGroup.Is? = nil) {
            self.`in` = `in`
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts7.Preferences.Request.ListHeaders {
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

extension ChargebeeContracts7.Preferences.Request.ListHeaders {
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

extension ChargebeeContracts7.Preferences.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListValue: Hashable, Sendable, JSON.Coded {
        public var preference: Chargebee.Preference

        public init(preference: Chargebee.Preference) {
            self.preference = preference
        }
    }
}

extension ChargebeeContracts7.Preferences.Request.CreateHeaders {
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

extension ChargebeeContracts7.Preferences.Request.CreateHeaders {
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

extension ChargebeeContracts7.Preferences.Request.Create {
    @Form(keys: .snake)
    public struct Preferences: Hashable, Sendable, Form.Coded {
        public var id: [String]
        public var value: [String]
        public var allowOverrideInInterface: [Bool]?
        public var level: [Int32]?
        public var criteria: [String]?

        public init(id: [String], value: [String], allowOverrideInInterface: [Bool]? = nil, level: [Int32]? = nil, criteria: [String]? = nil) {
            self.id = id
            self.value = value
            self.allowOverrideInInterface = allowOverrideInInterface
            self.level = level
            self.criteria = criteria
        }
    }
}

extension ChargebeeContracts7.Preferences.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var preference: Chargebee.Preference

        public init(preference: Chargebee.Preference) {
            self.preference = preference
        }
    }
}
