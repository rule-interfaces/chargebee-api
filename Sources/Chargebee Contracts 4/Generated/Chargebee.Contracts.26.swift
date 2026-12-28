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

extension ChargebeeContracts4.Estimates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpdateSubscriptionForItems: UpdateSubscriptionForItems.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.CreateHeaders,
                _ request: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create
            ) async throws(Chargebee.Failure) -> ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Reply.Create
        }
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems: HTTP.Interface {}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/estimates/update_subscription_for_items"
        HTTP.Header.record(ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.CreateHeaders.self)
        HTTP.Body.form(ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.self)
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems {
    public enum Request {}
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request {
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

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request {
    @Form(keys: .snake)
    public struct Create: Hashable, Sendable, Form.Coded {
        public var changesScheduledAt: Int64?
        public var changeOption: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.ChangeOption?
        public var mandatoryItemsToRemove: [String]?
        public var replaceItemsList: Bool?
        public var invoiceDate: Int64?
        public var billingCycles: Int32?
        public var termsToCharge: Int32?
        public var reactivateFrom: Int64?
        public var billingAlignmentMode: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.BillingAlignmentMode?
        public var couponIds: [String]?
        public var replaceCouponList: Bool?
        public var prorate: Bool?
        public var endOfTerm: Bool?
        public var forceTermReset: Bool?
        public var reactivate: Bool?
        public var includeDelayedCharges: Bool?
        public var useExistingBalances: Bool?
        public var invoiceImmediately: Bool?
        public var invoiceUsages: Bool?
        public var subscription: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Subscription?
        public var billingAddress: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.BillingAddress?
        public var shippingAddress: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.ShippingAddress?
        public var customer: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Customer?
        public var billingOverride: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.BillingOverride?
        public var subscriptionItems: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.SubscriptionItems?
        public var discounts: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Discounts?
        public var itemTiers: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.ItemTiers?

        @inline(never)
        public init(
            changesScheduledAt: Int64? = nil,
            changeOption: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.ChangeOption? = nil,
            mandatoryItemsToRemove: [String]? = nil,
            replaceItemsList: Bool? = nil,
            invoiceDate: Int64? = nil,
            billingCycles: Int32? = nil,
            termsToCharge: Int32? = nil,
            reactivateFrom: Int64? = nil,
            billingAlignmentMode: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.BillingAlignmentMode? = nil,
            couponIds: [String]? = nil,
            replaceCouponList: Bool? = nil,
            prorate: Bool? = nil,
            endOfTerm: Bool? = nil,
            forceTermReset: Bool? = nil,
            reactivate: Bool? = nil,
            includeDelayedCharges: Bool? = nil,
            useExistingBalances: Bool? = nil,
            invoiceImmediately: Bool? = nil,
            invoiceUsages: Bool? = nil,
            subscription: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Subscription? = nil,
            billingAddress: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.BillingAddress? = nil,
            shippingAddress: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.ShippingAddress? = nil,
            customer: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Customer? = nil,
            billingOverride: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.BillingOverride? = nil,
            subscriptionItems: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.SubscriptionItems? = nil,
            discounts: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Discounts? = nil,
            itemTiers: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.ItemTiers? = nil
        ) {
            self.changesScheduledAt = changesScheduledAt
            self.changeOption = changeOption
            self.mandatoryItemsToRemove = mandatoryItemsToRemove
            self.replaceItemsList = replaceItemsList
            self.invoiceDate = invoiceDate
            self.billingCycles = billingCycles
            self.termsToCharge = termsToCharge
            self.reactivateFrom = reactivateFrom
            self.billingAlignmentMode = billingAlignmentMode
            self.couponIds = couponIds
            self.replaceCouponList = replaceCouponList
            self.prorate = prorate
            self.endOfTerm = endOfTerm
            self.forceTermReset = forceTermReset
            self.reactivate = reactivate
            self.includeDelayedCharges = includeDelayedCharges
            self.useExistingBalances = useExistingBalances
            self.invoiceImmediately = invoiceImmediately
            self.invoiceUsages = invoiceUsages
            self.subscription = subscription
            self.billingAddress = billingAddress
            self.shippingAddress = shippingAddress
            self.customer = customer
            self.billingOverride = billingOverride
            self.subscriptionItems = subscriptionItems
            self.discounts = discounts
            self.itemTiers = itemTiers
        }
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems {
    public enum Reply {}
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var estimate: Chargebee.Estimate

        @inline(never)
        public init(estimate: Chargebee.Estimate) {
            self.estimate = estimate
        }
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.CreateHeaders {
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

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.CreateHeaders {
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

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.ChangeOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.BillingAlignmentMode {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Subscription.AutoCollection {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Subscription.OfflinePaymentMethod {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Subscription.FreePeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Subscription.TrialEndAction {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Subscription {
    public enum AutoCollection: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case on
        case off
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Subscription {
    public enum OfflinePaymentMethod: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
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

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Subscription {
    public enum FreePeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Subscription {
    public enum TrialEndAction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case siteDefault = "site_default"
        case planDefault = "plan_default"
        case activateSubscription = "activate_subscription"
        case cancelSubscription = "cancel_subscription"
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.BillingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.BillingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.ShippingAddress.ValidationStatus {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.ShippingAddress {
    public enum ValidationStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case notValidated = "not_validated"
        case valid
        case partiallyValid = "partially_valid"
        case invalid
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.SubscriptionItems.ChargeOnEvent {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.SubscriptionItems.ChargeOnOption {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.SubscriptionItems.ProrationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.SubscriptionItems {
    public enum ChargeOnEvent: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case subscriptionCreation = "subscription_creation"
        case subscriptionTrialStart = "subscription_trial_start"
        case planActivation = "plan_activation"
        case subscriptionActivation = "subscription_activation"
        case contractTermination = "contract_termination"
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.SubscriptionItems {
    public enum ChargeOnOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case onEvent = "on_event"
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.SubscriptionItems {
    public enum ProrationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fullTerm = "full_term"
        case partialTerm = "partial_term"
        case none
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Discounts.ApplyOn {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Discounts.DurationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Discounts.PeriodUnit {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Discounts.OperationType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Discounts {
    public enum ApplyOn: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case invoiceAmount = "invoice_amount"
        case specificItemPrice = "specific_item_price"
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Discounts {
    public enum DurationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case oneTime = "one_time"
        case forever
        case limitedPeriod = "limited_period"
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Discounts {
    public enum PeriodUnit: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case day
        case week
        case month
        case year
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Discounts {
    public enum OperationType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case add
        case remove
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.ItemTiers.PricingType {
    public var description: String { rawValue }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.ItemTiers {
    public enum PricingType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case perUnit = "per_unit"
        case flatFee = "flat_fee"
        case package
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create {
    public enum ChangeOption: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediately
        case endOfTerm = "end_of_term"
        case specificDate = "specific_date"
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create {
    public enum BillingAlignmentMode: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case immediate
        case delayed
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct Subscription: Hashable, Sendable, Form.Coded {
        public var id: String
        public var startDate: Int64?
        public var trialEnd: Int64?
        public var autoCollection: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Subscription.AutoCollection?
        public var offlinePaymentMethod: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Subscription.OfflinePaymentMethod?
        public var freePeriod: Int32?
        public var freePeriodUnit: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Subscription.FreePeriodUnit?
        public var trialEndAction: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Subscription.TrialEndAction?

        public init(
            id: String,
            startDate: Int64? = nil,
            trialEnd: Int64? = nil,
            autoCollection: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Subscription.AutoCollection? = nil,
            offlinePaymentMethod: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Subscription.OfflinePaymentMethod? = nil,
            freePeriod: Int32? = nil,
            freePeriodUnit: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Subscription.FreePeriodUnit? = nil,
            trialEndAction: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Subscription.TrialEndAction? = nil
        ) {
            self.id = id
            self.startDate = startDate
            self.trialEnd = trialEnd
            self.autoCollection = autoCollection
            self.offlinePaymentMethod = offlinePaymentMethod
            self.freePeriod = freePeriod
            self.freePeriodUnit = freePeriodUnit
            self.trialEndAction = trialEndAction
        }
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct BillingAddress: Hashable, Sendable, Form.Coded {
        public var line1: String?
        public var line2: String?
        public var line3: String?
        public var city: String?
        public var stateCode: String?
        public var zip: String?
        public var country: String?
        public var validationStatus: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.BillingAddress.ValidationStatus?

        public init(
            line1: String? = nil,
            line2: String? = nil,
            line3: String? = nil,
            city: String? = nil,
            stateCode: String? = nil,
            zip: String? = nil,
            country: String? = nil,
            validationStatus: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.BillingAddress.ValidationStatus? = nil
        ) {
            self.line1 = line1
            self.line2 = line2
            self.line3 = line3
            self.city = city
            self.stateCode = stateCode
            self.zip = zip
            self.country = country
            self.validationStatus = validationStatus
        }
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct ShippingAddress: Hashable, Sendable, Form.Coded {
        public var line1: String?
        public var line2: String?
        public var line3: String?
        public var city: String?
        public var stateCode: String?
        public var zip: String?
        public var country: String?
        public var validationStatus: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.ShippingAddress.ValidationStatus?

        public init(
            line1: String? = nil,
            line2: String? = nil,
            line3: String? = nil,
            city: String? = nil,
            stateCode: String? = nil,
            zip: String? = nil,
            country: String? = nil,
            validationStatus: ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.ShippingAddress.ValidationStatus? = nil
        ) {
            self.line1 = line1
            self.line2 = line2
            self.line3 = line3
            self.city = city
            self.stateCode = stateCode
            self.zip = zip
            self.country = country
            self.validationStatus = validationStatus
        }
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct Customer: Hashable, Sendable, Form.Coded {
        public var vatNumber: String?
        public var vatNumberPrefix: String?
        public var registeredForGst: Bool?

        public init(vatNumber: String? = nil, vatNumberPrefix: String? = nil, registeredForGst: Bool? = nil) {
            self.vatNumber = vatNumber
            self.vatNumberPrefix = vatNumberPrefix
            self.registeredForGst = registeredForGst
        }
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct BillingOverride: Hashable, Sendable, Form.Coded {
        public var maxExcessPaymentUsage: Int64?
        public var maxRefundableCreditsUsage: Int64?

        public init(maxExcessPaymentUsage: Int64? = nil, maxRefundableCreditsUsage: Int64? = nil) {
            self.maxExcessPaymentUsage = maxExcessPaymentUsage
            self.maxRefundableCreditsUsage = maxRefundableCreditsUsage
        }
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct SubscriptionItems: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]
        public var quantity: [Int32]?
        public var quantityInDecimal: [String]?
        public var unitPrice: [Int64]?
        public var unitPriceInDecimal: [String]?
        public var billingCycles: [Int32]?
        public var trialEnd: [Int64]?
        public var servicePeriodDays: [Int32]?
        public var chargeOnEvent: [ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.SubscriptionItems.ChargeOnEvent]?
        public var chargeOnce: [Bool]?
        public var chargeOnOption: [ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.SubscriptionItems.ChargeOnOption]?
        public var description: [String]?
        public var prorationType: [ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.SubscriptionItems.ProrationType]?

        public init(
            itemPriceId: [String],
            quantity: [Int32]? = nil,
            quantityInDecimal: [String]? = nil,
            unitPrice: [Int64]? = nil,
            unitPriceInDecimal: [String]? = nil,
            billingCycles: [Int32]? = nil,
            trialEnd: [Int64]? = nil,
            servicePeriodDays: [Int32]? = nil,
            chargeOnEvent: [ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.SubscriptionItems.ChargeOnEvent]? = nil,
            chargeOnce: [Bool]? = nil,
            chargeOnOption: [ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.SubscriptionItems.ChargeOnOption]? = nil,
            description: [String]? = nil,
            prorationType: [ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.SubscriptionItems.ProrationType]? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.unitPrice = unitPrice
            self.unitPriceInDecimal = unitPriceInDecimal
            self.billingCycles = billingCycles
            self.trialEnd = trialEnd
            self.servicePeriodDays = servicePeriodDays
            self.chargeOnEvent = chargeOnEvent
            self.chargeOnce = chargeOnce
            self.chargeOnOption = chargeOnOption
            self.description = description
            self.prorationType = prorationType
        }
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct Discounts: Hashable, Sendable, Form.Coded {
        public var durationType: [ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Discounts.DurationType]
        public var operationType: [ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Discounts.OperationType]
        public var applyOn: [ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Discounts.ApplyOn]?
        public var percentage: [Double]?
        public var amount: [Int64]?
        public var period: [Int32]?
        public var periodUnit: [ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Discounts.PeriodUnit]?
        public var includedInMrr: [Bool]?
        public var itemPriceId: [String]?
        public var quantity: [Int32]?
        public var id: [String]?
        public var description: [String]?

        public init(
            durationType: [ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Discounts.DurationType],
            operationType: [ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Discounts.OperationType],
            applyOn: [ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Discounts.ApplyOn]? = nil,
            percentage: [Double]? = nil,
            amount: [Int64]? = nil,
            period: [Int32]? = nil,
            periodUnit: [ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.Discounts.PeriodUnit]? = nil,
            includedInMrr: [Bool]? = nil,
            itemPriceId: [String]? = nil,
            quantity: [Int32]? = nil,
            id: [String]? = nil,
            description: [String]? = nil
        ) {
            self.durationType = durationType
            self.operationType = operationType
            self.applyOn = applyOn
            self.percentage = percentage
            self.amount = amount
            self.period = period
            self.periodUnit = periodUnit
            self.includedInMrr = includedInMrr
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.id = id
            self.description = description
        }
    }
}

extension ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create {
    @Form(keys: .snake)
    public struct ItemTiers: Hashable, Sendable, Form.Coded {
        public var itemPriceId: [String]?
        public var startingUnit: [Int32]?
        public var endingUnit: [Int32]?
        public var price: [Int64]?
        public var startingUnitInDecimal: [String]?
        public var endingUnitInDecimal: [String]?
        public var priceInDecimal: [String]?
        public var pricingType: [ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.ItemTiers.PricingType]?
        public var packageSize: [Int32]?

        public init(
            itemPriceId: [String]? = nil,
            startingUnit: [Int32]? = nil,
            endingUnit: [Int32]? = nil,
            price: [Int64]? = nil,
            startingUnitInDecimal: [String]? = nil,
            endingUnitInDecimal: [String]? = nil,
            priceInDecimal: [String]? = nil,
            pricingType: [ChargebeeContracts4.Estimates.UpdateSubscriptionForItems.Request.Create.ItemTiers.PricingType]? = nil,
            packageSize: [Int32]? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.startingUnit = startingUnit
            self.endingUnit = endingUnit
            self.price = price
            self.startingUnitInDecimal = startingUnitInDecimal
            self.endingUnitInDecimal = endingUnitInDecimal
            self.priceInDecimal = priceInDecimal
            self.pricingType = pricingType
            self.packageSize = packageSize
        }
    }
}
