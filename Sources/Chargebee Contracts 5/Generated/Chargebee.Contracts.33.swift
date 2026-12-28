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

extension ChargebeeContracts5.Exports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts5.Exports.Subscriptions.Request.CreateHeaders,
                _ request: ChargebeeContracts5.Exports.Subscriptions.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts5.Exports.Subscriptions.Reply.Create
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions: HTTP.Interface {}

extension ChargebeeContracts5.Exports.Subscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/exports/subscriptions"
        HTTP.Header.record(ChargebeeContracts5.Exports.Subscriptions.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts5.Exports.Subscriptions.Request.Create.self)
    }
}

extension ChargebeeContracts5.Exports.Subscriptions {
    public enum Request {}
}

extension ChargebeeContracts5.Exports.Subscriptions.Request {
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

extension ChargebeeContracts5.Exports.Subscriptions.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var exportType: ChargebeeContracts5.Exports.Subscriptions.Request.Create.ExportType?
        public var itemId: ChargebeeContracts5.Exports.Subscriptions.Request.Create.ItemId?
        public var itemPriceId: ChargebeeContracts5.Exports.Subscriptions.Request.Create.ItemPriceId?
        public var cancelReasonCode: ChargebeeContracts5.Exports.Subscriptions.Request.Create.CancelReasonCode?
        public var subscription: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription?

        @inline(never)
        public init(
            exportType: ChargebeeContracts5.Exports.Subscriptions.Request.Create.ExportType? = nil,
            itemId: ChargebeeContracts5.Exports.Subscriptions.Request.Create.ItemId? = nil,
            itemPriceId: ChargebeeContracts5.Exports.Subscriptions.Request.Create.ItemPriceId? = nil,
            cancelReasonCode: ChargebeeContracts5.Exports.Subscriptions.Request.Create.CancelReasonCode? = nil,
            subscription: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription? = nil
        ) {
            self.exportType = exportType
            self.itemId = itemId
            self.itemPriceId = itemPriceId
            self.cancelReasonCode = cancelReasonCode
            self.subscription = subscription
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions {
    public enum Reply {}
}

extension ChargebeeContracts5.Exports.Subscriptions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var export: Chargebee.Export

        public init(export: Chargebee.Export) {
            self.export = export
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Subscriptions.Request.CreateHeaders {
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

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.ExportType {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Status.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Status.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Status.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Status.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Status {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case future
        case inTrial = "in_trial"
        case active
        case nonRenewing = "non_renewing"
        case paused
        case cancelled
        case transferred
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Status {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case future
        case inTrial = "in_trial"
        case active
        case nonRenewing = "non_renewing"
        case paused
        case cancelled
        case transferred
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Status {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case future
        case inTrial = "in_trial"
        case active
        case nonRenewing = "non_renewing"
        case paused
        case cancelled
        case transferred
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Status {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case future
        case inTrial = "in_trial"
        case active
        case nonRenewing = "non_renewing"
        case paused
        case cancelled
        case transferred
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notPaid = "not_paid"
        case noCard = "no_card"
        case fraudReviewFailed = "fraud_review_failed"
        case nonCompliantEuCustomer = "non_compliant_eu_customer"
        case taxCalculationFailed = "tax_calculation_failed"
        case currencyIncompatibleWithGateway = "currency_incompatible_with_gateway"
        case nonCompliantCustomer = "non_compliant_customer"
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notPaid = "not_paid"
        case noCard = "no_card"
        case fraudReviewFailed = "fraud_review_failed"
        case nonCompliantEuCustomer = "non_compliant_eu_customer"
        case taxCalculationFailed = "tax_calculation_failed"
        case currencyIncompatibleWithGateway = "currency_incompatible_with_gateway"
        case nonCompliantCustomer = "non_compliant_customer"
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notPaid = "not_paid"
        case noCard = "no_card"
        case fraudReviewFailed = "fraud_review_failed"
        case nonCompliantEuCustomer = "non_compliant_eu_customer"
        case taxCalculationFailed = "tax_calculation_failed"
        case currencyIncompatibleWithGateway = "currency_incompatible_with_gateway"
        case nonCompliantCustomer = "non_compliant_customer"
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notPaid = "not_paid"
        case noCard = "no_card"
        case fraudReviewFailed = "fraud_review_failed"
        case nonCompliantEuCustomer = "non_compliant_eu_customer"
        case taxCalculationFailed = "tax_calculation_failed"
        case currencyIncompatibleWithGateway = "currency_incompatible_with_gateway"
        case nonCompliantCustomer = "non_compliant_customer"
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.RemainingBillingCycles.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.RemainingBillingCycles {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.ActivatedAt.IsPresent {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.ActivatedAt {
    public enum IsPresent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.HasScheduledChanges.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.HasScheduledChanges {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.OfflinePaymentMethod.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.OfflinePaymentMethod.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.OfflinePaymentMethod.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.OfflinePaymentMethod.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.OfflinePaymentMethod {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noPreference = "no_preference"
        case cash
        case check
        case bankTransfer = "bank_transfer"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case boleto
        case usAutomatedBankTransfer = "us_automated_bank_transfer"
        case euAutomatedBankTransfer = "eu_automated_bank_transfer"
        case ukAutomatedBankTransfer = "uk_automated_bank_transfer"
        case jpAutomatedBankTransfer = "jp_automated_bank_transfer"
        case mxAutomatedBankTransfer = "mx_automated_bank_transfer"
        case custom
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.OfflinePaymentMethod {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noPreference = "no_preference"
        case cash
        case check
        case bankTransfer = "bank_transfer"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case boleto
        case usAutomatedBankTransfer = "us_automated_bank_transfer"
        case euAutomatedBankTransfer = "eu_automated_bank_transfer"
        case ukAutomatedBankTransfer = "uk_automated_bank_transfer"
        case jpAutomatedBankTransfer = "jp_automated_bank_transfer"
        case mxAutomatedBankTransfer = "mx_automated_bank_transfer"
        case custom
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.OfflinePaymentMethod {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noPreference = "no_preference"
        case cash
        case check
        case bankTransfer = "bank_transfer"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case boleto
        case usAutomatedBankTransfer = "us_automated_bank_transfer"
        case euAutomatedBankTransfer = "eu_automated_bank_transfer"
        case ukAutomatedBankTransfer = "uk_automated_bank_transfer"
        case jpAutomatedBankTransfer = "jp_automated_bank_transfer"
        case mxAutomatedBankTransfer = "mx_automated_bank_transfer"
        case custom
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.OfflinePaymentMethod {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case noPreference = "no_preference"
        case cash
        case check
        case bankTransfer = "bank_transfer"
        case achCredit = "ach_credit"
        case sepaCredit = "sepa_credit"
        case boleto
        case usAutomatedBankTransfer = "us_automated_bank_transfer"
        case euAutomatedBankTransfer = "eu_automated_bank_transfer"
        case ukAutomatedBankTransfer = "uk_automated_bank_transfer"
        case jpAutomatedBankTransfer = "jp_automated_bank_transfer"
        case mxAutomatedBankTransfer = "mx_automated_bank_transfer"
        case custom
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.AutoCloseInvoices.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.AutoCloseInvoices {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Channel.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Channel.IsNot {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Channel.In {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Channel.NotIn {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Channel {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Channel {
    public enum IsNot: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Channel {
    public enum In: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Channel {
    public enum NotIn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case web
        case appStore = "app_store"
        case playStore = "play_store"
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Decommissioned.Is {
    public var description: String { rawValue }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Decommissioned {
    public enum Is: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct Id: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var `in`: String?
        public var notIn: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, in: String? = nil, notIn: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct CustomerId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var `in`: String?
        public var notIn: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, in: String? = nil, notIn: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct Status: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Status.Is?
        public var isNot: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Status.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Status.In?
        public var notIn: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Status.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Status.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Status.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Status.In? = nil,
            notIn: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Status.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct CancelReason: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason.Is?
        public var isNot: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason.In?
        public var notIn: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason.NotIn?
        public var isPresent: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason.IsPresent?

        public init(
            is: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason.In? = nil,
            notIn: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason.NotIn? = nil,
            isPresent: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason.IsPresent? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct RemainingBillingCycles: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var lt: String?
        public var lte: String?
        public var gt: String?
        public var gte: String?
        public var between: String?
        public var isPresent: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.RemainingBillingCycles.IsPresent?

        public init(
            is: String? = nil,
            isNot: String? = nil,
            lt: String? = nil,
            lte: String? = nil,
            gt: String? = nil,
            gte: String? = nil,
            between: String? = nil,
            isPresent: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.RemainingBillingCycles.IsPresent? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.lt = lt
            self.lte = lte
            self.gt = gt
            self.gte = gte
            self.between = between
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct CreatedAt: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var on: String?
        public var between: String?

        public init(after: String? = nil, before: String? = nil, on: String? = nil, between: String? = nil) {
            self.after = after
            self.before = before
            self.on = on
            self.between = between
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct ActivatedAt: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var on: String?
        public var between: String?
        public var isPresent: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.ActivatedAt.IsPresent?

        public init(
            after: String? = nil,
            before: String? = nil,
            on: String? = nil,
            between: String? = nil,
            isPresent: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.ActivatedAt.IsPresent? = nil
        ) {
            self.after = after
            self.before = before
            self.on = on
            self.between = between
            self.isPresent = isPresent
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct NextBillingAt: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var on: String?
        public var between: String?

        public init(after: String? = nil, before: String? = nil, on: String? = nil, between: String? = nil) {
            self.after = after
            self.before = before
            self.on = on
            self.between = between
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct CancelledAt: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var on: String?
        public var between: String?

        public init(after: String? = nil, before: String? = nil, on: String? = nil, between: String? = nil) {
            self.after = after
            self.before = before
            self.on = on
            self.between = between
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct HasScheduledChanges: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.HasScheduledChanges.Is?

        public init(is: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.HasScheduledChanges.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct UpdatedAt: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var before: String?
        public var on: String?
        public var between: String?

        public init(after: String? = nil, before: String? = nil, on: String? = nil, between: String? = nil) {
            self.after = after
            self.before = before
            self.on = on
            self.between = between
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct OfflinePaymentMethod: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.OfflinePaymentMethod.Is?
        public var isNot: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.OfflinePaymentMethod.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.OfflinePaymentMethod.In?
        public var notIn: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.OfflinePaymentMethod.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.OfflinePaymentMethod.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.OfflinePaymentMethod.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.OfflinePaymentMethod.In? = nil,
            notIn: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.OfflinePaymentMethod.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct AutoCloseInvoices: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.AutoCloseInvoices.Is?

        public init(is: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.AutoCloseInvoices.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct Channel: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Channel.Is?
        public var isNot: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Channel.IsNot?
        public var `in`: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Channel.In?
        public var notIn: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Channel.NotIn?

        public init(
            is: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Channel.Is? = nil,
            isNot: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Channel.IsNot? = nil,
            in: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Channel.In? = nil,
            notIn: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Channel.NotIn? = nil
        ) {
            self.`is` = `is`
            self.isNot = isNot
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription {
    @Form(keys: .snake)
    public struct Decommissioned: Hashable, Sendable, Form.Coded {
        public var `is`: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Decommissioned.Is?

        public init(is: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Decommissioned.Is? = nil) {
            self.`is` = `is`
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create {
    public enum ExportType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case data
        case importFriendlyData = "import_friendly_data"
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create {
    @Form(keys: .snake)
    public struct ItemId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var `in`: String?
        public var notIn: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, in: String? = nil, notIn: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create {
    @Form(keys: .snake)
    public struct ItemPriceId: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var `in`: String?
        public var notIn: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, in: String? = nil, notIn: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create {
    @Form(keys: .snake)
    public struct CancelReasonCode: Hashable, Sendable, Form.Coded {
        public var `is`: String?
        public var isNot: String?
        public var startsWith: String?
        public var `in`: String?
        public var notIn: String?

        public init(is: String? = nil, isNot: String? = nil, startsWith: String? = nil, in: String? = nil, notIn: String? = nil) {
            self.`is` = `is`
            self.isNot = isNot
            self.startsWith = startsWith
            self.`in` = `in`
            self.notIn = notIn
        }
    }
}

extension ChargebeeContracts5.Exports.Subscriptions.Request.Create {
    @Form(keys: .snake)
    public struct Subscription: Hashable, Sendable, Form.Coded {
        public var id: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Id?
        public var customerId: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CustomerId?
        public var status: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Status?
        public var cancelReason: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason?
        public var remainingBillingCycles: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.RemainingBillingCycles?
        public var createdAt: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CreatedAt?
        public var activatedAt: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.ActivatedAt?
        public var nextBillingAt: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.NextBillingAt?
        public var cancelledAt: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelledAt?
        public var hasScheduledChanges: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.HasScheduledChanges?
        public var updatedAt: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.UpdatedAt?
        public var offlinePaymentMethod: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.OfflinePaymentMethod?
        public var autoCloseInvoices: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.AutoCloseInvoices?
        public var channel: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Channel?
        public var decommissioned: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Decommissioned?

        @inline(never)
        public init(
            id: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Id? = nil,
            customerId: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CustomerId? = nil,
            status: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Status? = nil,
            cancelReason: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelReason? = nil,
            remainingBillingCycles: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.RemainingBillingCycles? = nil,
            createdAt: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CreatedAt? = nil,
            activatedAt: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.ActivatedAt? = nil,
            nextBillingAt: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.NextBillingAt? = nil,
            cancelledAt: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.CancelledAt? = nil,
            hasScheduledChanges: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.HasScheduledChanges? = nil,
            updatedAt: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.UpdatedAt? = nil,
            offlinePaymentMethod: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.OfflinePaymentMethod? = nil,
            autoCloseInvoices: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.AutoCloseInvoices? = nil,
            channel: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Channel? = nil,
            decommissioned: ChargebeeContracts5.Exports.Subscriptions.Request.Create.Subscription.Decommissioned? = nil
        ) {
            self.id = id
            self.customerId = customerId
            self.status = status
            self.cancelReason = cancelReason
            self.remainingBillingCycles = remainingBillingCycles
            self.createdAt = createdAt
            self.activatedAt = activatedAt
            self.nextBillingAt = nextBillingAt
            self.cancelledAt = cancelledAt
            self.hasScheduledChanges = hasScheduledChanges
            self.updatedAt = updatedAt
            self.offlinePaymentMethod = offlinePaymentMethod
            self.autoCloseInvoices = autoCloseInvoices
            self.channel = channel
            self.decommissioned = decommissioned
        }
    }
}
