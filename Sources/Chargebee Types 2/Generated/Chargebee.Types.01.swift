public import Chargebee_Types_1
public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscription: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var currencyCode: String
        public var customerId: String
        public var status: Chargebee.Subscription.Status
        public var hasScheduledAdvanceInvoices: Bool
        public var hasScheduledChanges: Bool
        public var deleted: Bool
        public var decommissioned: Bool
        public var brandId: String?
        public var billingPeriod: Int32?
        public var billingPeriodUnit: Chargebee.Subscription.BillingPeriodUnit?
        public var startDate: Int64?
        public var trialEnd: Int64?
        public var remainingBillingCycles: Int32?
        public var poNumber: String?
        public var autoCollection: Chargebee.Subscription.AutoCollection?
        public var planQuantityInDecimal: String?
        public var planUnitPriceInDecimal: String?
        public var trialStart: Int64?
        public var trialEndAction: Chargebee.Subscription.TrialEndAction?
        public var currentTermStart: Int64?
        public var currentTermEnd: Int64?
        public var nextBillingAt: Int64?
        public var createdAt: Int64?
        public var startedAt: Int64?
        public var activatedAt: Int64?
        public var contractTermBillingCycleOnRenewal: Int32?
        public var overrideRelationship: Bool?
        public var pauseDate: Int64?
        public var resumeDate: Int64?
        public var cancelledAt: Int64?
        public var cancelReason: Chargebee.Subscription.CancelReason?
        public var createdFromIp: String?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var paymentSourceId: String?
        public var planFreeQuantityInDecimal: String?
        public var planAmountInDecimal: String?
        public var cancelScheduleCreatedAt: Int64?
        public var offlinePaymentMethod: Chargebee.Subscription.OfflinePaymentMethod?
        public var channel: Chargebee.Subscription.Channel?
        public var netTermDays: Int32?
        public var activeId: String?
        public var dueInvoicesCount: Int32?
        public var dueSince: Int64?
        public var totalDues: Int64?
        public var mrr: Int64?
        public var exchangeRate: JSON.Decimal?
        public var baseCurrencyCode: String?
        public var invoiceNotes: String?
        public var metaData: JSON?
        public var changesScheduledAt: Int64?
        public var cancelReasonCode: String?
        public var freePeriod: Int32?
        public var freePeriodUnit: Chargebee.Subscription.FreePeriodUnit?
        public var createPendingInvoices: Bool?
        public var autoCloseInvoices: Bool?
        public var businessEntityId: String?
        public var subscriptionItems: [Chargebee.Subscription.SubscriptionItems]?
        public var itemTiers: [Chargebee.Subscription.ItemTiers]?
        public var chargedItems: [Chargebee.Subscription.ChargedItems]?
        public var coupons: [Chargebee.Subscription.Coupons]?
        public var shippingAddress: Chargebee.Subscription.ShippingAddress?
        public var referralInfo: Chargebee.Subscription.ReferralInfo?
        public var billingOverride: Chargebee.Subscription.BillingOverride?
        public var contractTerm: Chargebee.Subscription.ContractTerm?
        public var discounts: [Chargebee.Subscription.Discounts]?
        @Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            id: String,
            currencyCode: String,
            customerId: String,
            status: Chargebee.Subscription.Status,
            hasScheduledAdvanceInvoices: Bool,
            hasScheduledChanges: Bool,
            deleted: Bool,
            decommissioned: Bool,
            brandId: String? = nil,
            billingPeriod: Int32? = nil,
            billingPeriodUnit: Chargebee.Subscription.BillingPeriodUnit? = nil,
            startDate: Int64? = nil,
            trialEnd: Int64? = nil,
            remainingBillingCycles: Int32? = nil,
            poNumber: String? = nil,
            autoCollection: Chargebee.Subscription.AutoCollection? = nil,
            planQuantityInDecimal: String? = nil,
            planUnitPriceInDecimal: String? = nil,
            trialStart: Int64? = nil,
            trialEndAction: Chargebee.Subscription.TrialEndAction? = nil,
            currentTermStart: Int64? = nil,
            currentTermEnd: Int64? = nil,
            nextBillingAt: Int64? = nil,
            createdAt: Int64? = nil,
            startedAt: Int64? = nil,
            activatedAt: Int64? = nil,
            contractTermBillingCycleOnRenewal: Int32? = nil,
            overrideRelationship: Bool? = nil,
            pauseDate: Int64? = nil,
            resumeDate: Int64? = nil,
            cancelledAt: Int64? = nil,
            cancelReason: Chargebee.Subscription.CancelReason? = nil,
            createdFromIp: String? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            paymentSourceId: String? = nil,
            planFreeQuantityInDecimal: String? = nil,
            planAmountInDecimal: String? = nil,
            cancelScheduleCreatedAt: Int64? = nil,
            offlinePaymentMethod: Chargebee.Subscription.OfflinePaymentMethod? = nil,
            channel: Chargebee.Subscription.Channel? = nil,
            netTermDays: Int32? = nil,
            activeId: String? = nil,
            dueInvoicesCount: Int32? = nil,
            dueSince: Int64? = nil,
            totalDues: Int64? = nil,
            mrr: Int64? = nil,
            exchangeRate: JSON.Decimal? = nil,
            baseCurrencyCode: String? = nil,
            invoiceNotes: String? = nil,
            metaData: JSON? = nil,
            changesScheduledAt: Int64? = nil,
            cancelReasonCode: String? = nil,
            freePeriod: Int32? = nil,
            freePeriodUnit: Chargebee.Subscription.FreePeriodUnit? = nil,
            createPendingInvoices: Bool? = nil,
            autoCloseInvoices: Bool? = nil,
            businessEntityId: String? = nil,
            subscriptionItems: [Chargebee.Subscription.SubscriptionItems]? = nil,
            itemTiers: [Chargebee.Subscription.ItemTiers]? = nil,
            chargedItems: [Chargebee.Subscription.ChargedItems]? = nil,
            coupons: [Chargebee.Subscription.Coupons]? = nil,
            shippingAddress: Chargebee.Subscription.ShippingAddress? = nil,
            referralInfo: Chargebee.Subscription.ReferralInfo? = nil,
            billingOverride: Chargebee.Subscription.BillingOverride? = nil,
            contractTerm: Chargebee.Subscription.ContractTerm? = nil,
            discounts: [Chargebee.Subscription.Discounts]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.currencyCode = currencyCode
            self.customerId = customerId
            self.status = status
            self.hasScheduledAdvanceInvoices = hasScheduledAdvanceInvoices
            self.hasScheduledChanges = hasScheduledChanges
            self.deleted = deleted
            self.decommissioned = decommissioned
            self.brandId = brandId
            self.billingPeriod = billingPeriod
            self.billingPeriodUnit = billingPeriodUnit
            self.startDate = startDate
            self.trialEnd = trialEnd
            self.remainingBillingCycles = remainingBillingCycles
            self.poNumber = poNumber
            self.autoCollection = autoCollection
            self.planQuantityInDecimal = planQuantityInDecimal
            self.planUnitPriceInDecimal = planUnitPriceInDecimal
            self.trialStart = trialStart
            self.trialEndAction = trialEndAction
            self.currentTermStart = currentTermStart
            self.currentTermEnd = currentTermEnd
            self.nextBillingAt = nextBillingAt
            self.createdAt = createdAt
            self.startedAt = startedAt
            self.activatedAt = activatedAt
            self.contractTermBillingCycleOnRenewal = contractTermBillingCycleOnRenewal
            self.overrideRelationship = overrideRelationship
            self.pauseDate = pauseDate
            self.resumeDate = resumeDate
            self.cancelledAt = cancelledAt
            self.cancelReason = cancelReason
            self.createdFromIp = createdFromIp
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.paymentSourceId = paymentSourceId
            self.planFreeQuantityInDecimal = planFreeQuantityInDecimal
            self.planAmountInDecimal = planAmountInDecimal
            self.cancelScheduleCreatedAt = cancelScheduleCreatedAt
            self.offlinePaymentMethod = offlinePaymentMethod
            self.channel = channel
            self.netTermDays = netTermDays
            self.activeId = activeId
            self.dueInvoicesCount = dueInvoicesCount
            self.dueSince = dueSince
            self.totalDues = totalDues
            self.mrr = mrr
            self.exchangeRate = exchangeRate
            self.baseCurrencyCode = baseCurrencyCode
            self.invoiceNotes = invoiceNotes
            self.metaData = metaData
            self.changesScheduledAt = changesScheduledAt
            self.cancelReasonCode = cancelReasonCode
            self.freePeriod = freePeriod
            self.freePeriodUnit = freePeriodUnit
            self.createPendingInvoices = createPendingInvoices
            self.autoCloseInvoices = autoCloseInvoices
            self.businessEntityId = businessEntityId
            self.subscriptionItems = subscriptionItems
            self.itemTiers = itemTiers
            self.chargedItems = chargedItems
            self.coupons = coupons
            self.shippingAddress = shippingAddress
            self.referralInfo = referralInfo
            self.billingOverride = billingOverride
            self.contractTerm = contractTerm
            self.discounts = discounts
            self.additional = additional
        }
    }
}

extension Chargebee.Subscription.BillingPeriodUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "day": .day
            case "week": .week
            case "month": .month
            case "year": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "day"
        case .week: "week"
        case .month: "month"
        case .year: "year"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.AutoCollection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "future": .future
            case "in_trial": .inTrial
            case "active": .active
            case "non_renewing": .nonRenewing
            case "paused": .paused
            case "cancelled": .cancelled
            case "transferred": .transferred
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .future: "future"
        case .inTrial: "in_trial"
        case .active: "active"
        case .nonRenewing: "non_renewing"
        case .paused: "paused"
        case .cancelled: "cancelled"
        case .transferred: "transferred"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.TrialEndAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "site_default": .siteDefault
            case "plan_default": .planDefault
            case "activate_subscription": .activateSubscription
            case "cancel_subscription": .cancelSubscription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .siteDefault: "site_default"
        case .planDefault: "plan_default"
        case .activateSubscription: "activate_subscription"
        case .cancelSubscription: "cancel_subscription"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.CancelReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_paid": .notPaid
            case "no_card": .noCard
            case "fraud_review_failed": .fraudReviewFailed
            case "non_compliant_eu_customer": .nonCompliantEuCustomer
            case "tax_calculation_failed": .taxCalculationFailed
            case "currency_incompatible_with_gateway": .currencyIncompatibleWithGateway
            case "non_compliant_customer": .nonCompliantCustomer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notPaid: "not_paid"
        case .noCard: "no_card"
        case .fraudReviewFailed: "fraud_review_failed"
        case .nonCompliantEuCustomer: "non_compliant_eu_customer"
        case .taxCalculationFailed: "tax_calculation_failed"
        case .currencyIncompatibleWithGateway: "currency_incompatible_with_gateway"
        case .nonCompliantCustomer: "non_compliant_customer"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.OfflinePaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no_preference": .noPreference
            case "cash": .cash
            case "check": .check
            case "bank_transfer": .bankTransfer
            case "ach_credit": .achCredit
            case "sepa_credit": .sepaCredit
            case "boleto": .boleto
            case "us_automated_bank_transfer": .usAutomatedBankTransfer
            case "eu_automated_bank_transfer": .euAutomatedBankTransfer
            case "uk_automated_bank_transfer": .ukAutomatedBankTransfer
            case "jp_automated_bank_transfer": .jpAutomatedBankTransfer
            case "mx_automated_bank_transfer": .mxAutomatedBankTransfer
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noPreference: "no_preference"
        case .cash: "cash"
        case .check: "check"
        case .bankTransfer: "bank_transfer"
        case .achCredit: "ach_credit"
        case .sepaCredit: "sepa_credit"
        case .boleto: "boleto"
        case .usAutomatedBankTransfer: "us_automated_bank_transfer"
        case .euAutomatedBankTransfer: "eu_automated_bank_transfer"
        case .ukAutomatedBankTransfer: "uk_automated_bank_transfer"
        case .jpAutomatedBankTransfer: "jp_automated_bank_transfer"
        case .mxAutomatedBankTransfer: "mx_automated_bank_transfer"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "web": .web
            case "app_store": .appStore
            case "play_store": .playStore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .web: "web"
        case .appStore: "app_store"
        case .playStore: "play_store"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.FreePeriodUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "day": .day
            case "week": .week
            case "month": .month
            case "year": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "day"
        case .week: "week"
        case .month: "month"
        case .year: "year"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.SubscriptionItems.ItemType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan": .plan
            case "addon": .addon
            case "charge": .charge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plan: "plan"
        case .addon: "addon"
        case .charge: "charge"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.SubscriptionItems.BillingPeriodUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "day": .day
            case "week": .week
            case "month": .month
            case "year": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "day"
        case .week: "week"
        case .month: "month"
        case .year: "year"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.SubscriptionItems.ChargeOnEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "subscription_creation": .subscriptionCreation
            case "subscription_trial_start": .subscriptionTrialStart
            case "plan_activation": .planActivation
            case "subscription_activation": .subscriptionActivation
            case "contract_termination": .contractTermination
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subscriptionCreation: "subscription_creation"
        case .subscriptionTrialStart: "subscription_trial_start"
        case .planActivation: "plan_activation"
        case .subscriptionActivation: "subscription_activation"
        case .contractTermination: "contract_termination"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.SubscriptionItems.ChargeOnOption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "immediately": .immediately
            case "on_event": .onEvent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .immediately: "immediately"
        case .onEvent: "on_event"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.SubscriptionItems.ProrationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full_term": .fullTerm
            case "partial_term": .partialTerm
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fullTerm: "full_term"
        case .partialTerm: "partial_term"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.SubscriptionItems.UsageAccumulationResetFrequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "never": .never
            case "subscription_billing_frequency": .subscriptionBillingFrequency
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .never: "never"
        case .subscriptionBillingFrequency: "subscription_billing_frequency"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.SubscriptionItems {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plan
        case addon
        case charge
        case other(String)
    }
}

extension Chargebee.Subscription.SubscriptionItems {
    public enum BillingPeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension Chargebee.Subscription.SubscriptionItems {
    public enum ChargeOnEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscriptionCreation
        case subscriptionTrialStart
        case planActivation
        case subscriptionActivation
        case contractTermination
        case other(String)
    }
}

extension Chargebee.Subscription.SubscriptionItems {
    public enum ChargeOnOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediately
        case onEvent
        case other(String)
    }
}

extension Chargebee.Subscription.SubscriptionItems {
    public enum ProrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullTerm
        case partialTerm
        case none
        case other(String)
    }
}

extension Chargebee.Subscription.SubscriptionItems {
    public enum UsageAccumulationResetFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case never
        case subscriptionBillingFrequency
        case other(String)
    }
}

extension Chargebee.Subscription.ItemTiers.PricingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "per_unit": .perUnit
            case "flat_fee": .flatFee
            case "package": .package
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .perUnit: "per_unit"
        case .flatFee: "flat_fee"
        case .package: "package"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.ItemTiers {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perUnit
        case flatFee
        case package
        case other(String)
    }
}

extension Chargebee.Subscription.ShippingAddress.ValidationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_validated": .notValidated
            case "valid": .valid
            case "partially_valid": .partiallyValid
            case "invalid": .invalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notValidated: "not_validated"
        case .valid: "valid"
        case .partiallyValid: "partially_valid"
        case .invalid: "invalid"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.ShippingAddress {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.Subscription.ReferralInfo.RewardStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "paid": .paid
            case "invalid": .invalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .paid: "paid"
        case .invalid: "invalid"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.ReferralInfo.ReferralSystem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "referral_candy": .referralCandy
            case "referral_saasquatch": .referralSaasquatch
            case "friendbuy": .friendbuy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .referralCandy: "referral_candy"
        case .referralSaasquatch: "referral_saasquatch"
        case .friendbuy: "friendbuy"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.ReferralInfo.FriendOfferType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "coupon": .coupon
            case "coupon_code": .couponCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .coupon: "coupon"
        case .couponCode: "coupon_code"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.ReferralInfo.ReferrerRewardType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "referral_direct_reward": .referralDirectReward
            case "custom_promotional_credit": .customPromotionalCredit
            case "custom_revenue_percent_based": .customRevenuePercentBased
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .referralDirectReward: "referral_direct_reward"
        case .customPromotionalCredit: "custom_promotional_credit"
        case .customRevenuePercentBased: "custom_revenue_percent_based"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.ReferralInfo.NotifyReferralSystem {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "first_paid_conversion": .firstPaidConversion
            case "all_invoices": .allInvoices
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .firstPaidConversion: "first_paid_conversion"
        case .allInvoices: "all_invoices"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.ReferralInfo {
    public enum RewardStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case paid
        case invalid
        case other(String)
    }
}

extension Chargebee.Subscription.ReferralInfo {
    public enum ReferralSystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case referralCandy
        case referralSaasquatch
        case friendbuy
        case other(String)
    }
}

extension Chargebee.Subscription.ReferralInfo {
    public enum FriendOfferType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case coupon
        case couponCode
        case other(String)
    }
}

extension Chargebee.Subscription.ReferralInfo {
    public enum ReferrerRewardType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case referralDirectReward
        case customPromotionalCredit
        case customRevenuePercentBased
        case other(String)
    }
}

extension Chargebee.Subscription.ReferralInfo {
    public enum NotifyReferralSystem: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case firstPaidConversion
        case allInvoices
        case other(String)
    }
}

extension Chargebee.Subscription.ContractTerm.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "completed": .completed
            case "cancelled": .cancelled
            case "terminated": .terminated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .completed: "completed"
        case .cancelled: "cancelled"
        case .terminated: "terminated"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.ContractTerm.ActionAtTermEnd {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "renew": .renew
            case "evergreen": .evergreen
            case "cancel": .cancel
            case "renew_once": .renewOnce
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .renew: "renew"
        case .evergreen: "evergreen"
        case .cancel: "cancel"
        case .renewOnce: "renew_once"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.ContractTerm {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case completed
        case cancelled
        case terminated
        case other(String)
    }
}

extension Chargebee.Subscription.ContractTerm {
    public enum ActionAtTermEnd: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
        case renewOnce
        case other(String)
    }
}

extension Chargebee.Subscription.Discounts.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed_amount": .fixedAmount
            case "percentage": .percentage
            case "offer_quantity": .offerQuantity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedAmount: "fixed_amount"
        case .percentage: "percentage"
        case .offerQuantity: "offer_quantity"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.Discounts.DurationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "one_time": .oneTime
            case "forever": .forever
            case "limited_period": .limitedPeriod
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oneTime: "one_time"
        case .forever: "forever"
        case .limitedPeriod: "limited_period"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.Discounts.PeriodUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "day": .day
            case "week": .week
            case "month": .month
            case "year": .year
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "day"
        case .week: "week"
        case .month: "month"
        case .year: "year"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.Discounts.ApplyOn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invoice_amount": .invoiceAmount
            case "specific_item_price": .specificItemPrice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invoiceAmount: "invoice_amount"
        case .specificItemPrice: "specific_item_price"
        case .other(let value): value
        }
    }
}

extension Chargebee.Subscription.Discounts {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentage
        case offerQuantity
        case other(String)
    }
}

extension Chargebee.Subscription.Discounts {
    public enum DurationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneTime
        case forever
        case limitedPeriod
        case other(String)
    }
}

extension Chargebee.Subscription.Discounts {
    public enum PeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension Chargebee.Subscription.Discounts {
    public enum ApplyOn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoiceAmount
        case specificItemPrice
        case other(String)
    }
}

extension Chargebee.Subscription {
    public enum BillingPeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension Chargebee.Subscription {
    public enum AutoCollection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Chargebee.Subscription {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case future
        case inTrial
        case active
        case nonRenewing
        case paused
        case cancelled
        case transferred
        case other(String)
    }
}

extension Chargebee.Subscription {
    public enum TrialEndAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case siteDefault
        case planDefault
        case activateSubscription
        case cancelSubscription
        case other(String)
    }
}

extension Chargebee.Subscription {
    public enum CancelReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notPaid
        case noCard
        case fraudReviewFailed
        case nonCompliantEuCustomer
        case taxCalculationFailed
        case currencyIncompatibleWithGateway
        case nonCompliantCustomer
        case other(String)
    }
}

extension Chargebee.Subscription {
    public enum OfflinePaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noPreference
        case cash
        case check
        case bankTransfer
        case achCredit
        case sepaCredit
        case boleto
        case usAutomatedBankTransfer
        case euAutomatedBankTransfer
        case ukAutomatedBankTransfer
        case jpAutomatedBankTransfer
        case mxAutomatedBankTransfer
        case custom
        case other(String)
    }
}

extension Chargebee.Subscription {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case web
        case appStore
        case playStore
        case other(String)
    }
}

extension Chargebee.Subscription {
    public enum FreePeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension Chargebee.Subscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionItems: Hashable, Sendable, JSON.Coded {
        public var itemPriceId: String
        public var itemType: Chargebee.Subscription.SubscriptionItems.ItemType
        public var quantity: Int32?
        public var quantityInDecimal: String?
        public var unitPrice: Int64?
        public var unitPriceInDecimal: String?
        public var amount: Int64?
        public var currentTermStart: Int64?
        public var currentTermEnd: Int64?
        public var nextBillingAt: Int64?
        public var amountInDecimal: String?
        public var billingPeriod: Int32?
        public var billingPeriodUnit: Chargebee.Subscription.SubscriptionItems.BillingPeriodUnit?
        public var freeQuantity: Int32?
        public var freeQuantityInDecimal: String?
        public var trialEnd: Int64?
        public var billingCycles: Int32?
        public var servicePeriodDays: Int32?
        public var chargeOnEvent: Chargebee.Subscription.SubscriptionItems.ChargeOnEvent?
        public var chargeOnce: Bool?
        public var chargeOnOption: Chargebee.Subscription.SubscriptionItems.ChargeOnOption?
        public var prorationType: Chargebee.Subscription.SubscriptionItems.ProrationType?
        public var usageAccumulationResetFrequency: Chargebee.Subscription.SubscriptionItems.UsageAccumulationResetFrequency?
        public var description: String?

        public init(
            itemPriceId: String,
            itemType: Chargebee.Subscription.SubscriptionItems.ItemType,
            quantity: Int32? = nil,
            quantityInDecimal: String? = nil,
            unitPrice: Int64? = nil,
            unitPriceInDecimal: String? = nil,
            amount: Int64? = nil,
            currentTermStart: Int64? = nil,
            currentTermEnd: Int64? = nil,
            nextBillingAt: Int64? = nil,
            amountInDecimal: String? = nil,
            billingPeriod: Int32? = nil,
            billingPeriodUnit: Chargebee.Subscription.SubscriptionItems.BillingPeriodUnit? = nil,
            freeQuantity: Int32? = nil,
            freeQuantityInDecimal: String? = nil,
            trialEnd: Int64? = nil,
            billingCycles: Int32? = nil,
            servicePeriodDays: Int32? = nil,
            chargeOnEvent: Chargebee.Subscription.SubscriptionItems.ChargeOnEvent? = nil,
            chargeOnce: Bool? = nil,
            chargeOnOption: Chargebee.Subscription.SubscriptionItems.ChargeOnOption? = nil,
            prorationType: Chargebee.Subscription.SubscriptionItems.ProrationType? = nil,
            usageAccumulationResetFrequency: Chargebee.Subscription.SubscriptionItems.UsageAccumulationResetFrequency? = nil,
            description: String? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.itemType = itemType
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.unitPrice = unitPrice
            self.unitPriceInDecimal = unitPriceInDecimal
            self.amount = amount
            self.currentTermStart = currentTermStart
            self.currentTermEnd = currentTermEnd
            self.nextBillingAt = nextBillingAt
            self.amountInDecimal = amountInDecimal
            self.billingPeriod = billingPeriod
            self.billingPeriodUnit = billingPeriodUnit
            self.freeQuantity = freeQuantity
            self.freeQuantityInDecimal = freeQuantityInDecimal
            self.trialEnd = trialEnd
            self.billingCycles = billingCycles
            self.servicePeriodDays = servicePeriodDays
            self.chargeOnEvent = chargeOnEvent
            self.chargeOnce = chargeOnce
            self.chargeOnOption = chargeOnOption
            self.prorationType = prorationType
            self.usageAccumulationResetFrequency = usageAccumulationResetFrequency
            self.description = description
        }
    }
}

extension Chargebee.Subscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemTiers: Hashable, Sendable, JSON.Coded {
        public var itemPriceId: String
        public var startingUnit: Int32
        public var price: Int64
        public var index: Int32
        public var endingUnit: Int32?
        public var startingUnitInDecimal: String?
        public var endingUnitInDecimal: String?
        public var priceInDecimal: String?
        public var pricingType: Chargebee.Subscription.ItemTiers.PricingType?
        public var packageSize: Int32?

        public init(
            itemPriceId: String,
            startingUnit: Int32,
            price: Int64,
            index: Int32,
            endingUnit: Int32? = nil,
            startingUnitInDecimal: String? = nil,
            endingUnitInDecimal: String? = nil,
            priceInDecimal: String? = nil,
            pricingType: Chargebee.Subscription.ItemTiers.PricingType? = nil,
            packageSize: Int32? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.startingUnit = startingUnit
            self.price = price
            self.index = index
            self.endingUnit = endingUnit
            self.startingUnitInDecimal = startingUnitInDecimal
            self.endingUnitInDecimal = endingUnitInDecimal
            self.priceInDecimal = priceInDecimal
            self.pricingType = pricingType
            self.packageSize = packageSize
        }
    }
}

extension Chargebee.Subscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChargedItems: Hashable, Sendable, JSON.Coded {
        public var itemPriceId: String
        public var lastChargedAt: Int64

        public init(itemPriceId: String, lastChargedAt: Int64) {
            self.itemPriceId = itemPriceId
            self.lastChargedAt = lastChargedAt
        }
    }
}

extension Chargebee.Subscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Coupons: Hashable, Sendable, JSON.Coded {
        public var couponId: String
        public var appliedCount: Int32
        public var applyTill: Int64?
        public var couponCode: String?

        public init(couponId: String, appliedCount: Int32, applyTill: Int64? = nil, couponCode: String? = nil) {
            self.couponId = couponId
            self.appliedCount = appliedCount
            self.applyTill = applyTill
            self.couponCode = couponCode
        }
    }
}

extension Chargebee.Subscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingAddress: Hashable, Sendable, JSON.Coded {
        public var firstName: String?
        public var lastName: String?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var company: String?
        public var phone: String?
        public var line1: String?
        public var line2: String?
        public var line3: String?
        public var city: String?
        public var stateCode: String?
        public var state: String?
        public var country: String?
        public var zip: String?
        public var validationStatus: Chargebee.Subscription.ShippingAddress.ValidationStatus?

        public init(
            firstName: String? = nil,
            lastName: String? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            company: String? = nil,
            phone: String? = nil,
            line1: String? = nil,
            line2: String? = nil,
            line3: String? = nil,
            city: String? = nil,
            stateCode: String? = nil,
            state: String? = nil,
            country: String? = nil,
            zip: String? = nil,
            validationStatus: Chargebee.Subscription.ShippingAddress.ValidationStatus? = nil
        ) {
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.company = company
            self.phone = phone
            self.line1 = line1
            self.line2 = line2
            self.line3 = line3
            self.city = city
            self.stateCode = stateCode
            self.state = state
            self.country = country
            self.zip = zip
            self.validationStatus = validationStatus
        }
    }
}

extension Chargebee.Subscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferralInfo: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var campaignId: String
        public var postPurchaseWidgetEnabled: Bool
        public var referralCode: String?
        public var couponCode: String?
        public var referrerId: String?
        public var externalReferenceId: String?
        public var rewardStatus: Chargebee.Subscription.ReferralInfo.RewardStatus?
        public var referralSystem: Chargebee.Subscription.ReferralInfo.ReferralSystem?
        public var externalCampaignId: String?
        public var friendOfferType: Chargebee.Subscription.ReferralInfo.FriendOfferType?
        public var referrerRewardType: Chargebee.Subscription.ReferralInfo.ReferrerRewardType?
        public var notifyReferralSystem: Chargebee.Subscription.ReferralInfo.NotifyReferralSystem?
        public var destinationUrl: String?

        public init(
            accountId: String,
            campaignId: String,
            postPurchaseWidgetEnabled: Bool,
            referralCode: String? = nil,
            couponCode: String? = nil,
            referrerId: String? = nil,
            externalReferenceId: String? = nil,
            rewardStatus: Chargebee.Subscription.ReferralInfo.RewardStatus? = nil,
            referralSystem: Chargebee.Subscription.ReferralInfo.ReferralSystem? = nil,
            externalCampaignId: String? = nil,
            friendOfferType: Chargebee.Subscription.ReferralInfo.FriendOfferType? = nil,
            referrerRewardType: Chargebee.Subscription.ReferralInfo.ReferrerRewardType? = nil,
            notifyReferralSystem: Chargebee.Subscription.ReferralInfo.NotifyReferralSystem? = nil,
            destinationUrl: String? = nil
        ) {
            self.accountId = accountId
            self.campaignId = campaignId
            self.postPurchaseWidgetEnabled = postPurchaseWidgetEnabled
            self.referralCode = referralCode
            self.couponCode = couponCode
            self.referrerId = referrerId
            self.externalReferenceId = externalReferenceId
            self.rewardStatus = rewardStatus
            self.referralSystem = referralSystem
            self.externalCampaignId = externalCampaignId
            self.friendOfferType = friendOfferType
            self.referrerRewardType = referrerRewardType
            self.notifyReferralSystem = notifyReferralSystem
            self.destinationUrl = destinationUrl
        }
    }
}

extension Chargebee.Subscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingOverride: Hashable, Sendable, JSON.Coded {
        public var maxExcessPaymentUsage: Int64?
        public var maxRefundableCreditsUsage: Int64?

        public init(maxExcessPaymentUsage: Int64? = nil, maxRefundableCreditsUsage: Int64? = nil) {
            self.maxExcessPaymentUsage = maxExcessPaymentUsage
            self.maxRefundableCreditsUsage = maxRefundableCreditsUsage
        }
    }
}

extension Chargebee.Subscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContractTerm: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Chargebee.Subscription.ContractTerm.Status
        public var contractStart: Int64
        public var contractEnd: Int64
        public var billingCycle: Int32
        public var actionAtTermEnd: Chargebee.Subscription.ContractTerm.ActionAtTermEnd
        public var totalContractValue: Int64
        public var totalContractValueBeforeTax: Int64
        public var createdAt: Int64
        public var subscriptionId: String
        public var cancellationCutoffPeriod: Int32?
        public var remainingBillingCycles: Int32?

        public init(
            id: String,
            status: Chargebee.Subscription.ContractTerm.Status,
            contractStart: Int64,
            contractEnd: Int64,
            billingCycle: Int32,
            actionAtTermEnd: Chargebee.Subscription.ContractTerm.ActionAtTermEnd,
            totalContractValue: Int64,
            totalContractValueBeforeTax: Int64,
            createdAt: Int64,
            subscriptionId: String,
            cancellationCutoffPeriod: Int32? = nil,
            remainingBillingCycles: Int32? = nil
        ) {
            self.id = id
            self.status = status
            self.contractStart = contractStart
            self.contractEnd = contractEnd
            self.billingCycle = billingCycle
            self.actionAtTermEnd = actionAtTermEnd
            self.totalContractValue = totalContractValue
            self.totalContractValueBeforeTax = totalContractValueBeforeTax
            self.createdAt = createdAt
            self.subscriptionId = subscriptionId
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
            self.remainingBillingCycles = remainingBillingCycles
        }
    }
}

extension Chargebee.Subscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Chargebee.Subscription.Discounts.TypeValue
        public var durationType: Chargebee.Subscription.Discounts.DurationType
        public var includedInMrr: Bool
        public var applyOn: Chargebee.Subscription.Discounts.ApplyOn
        public var createdAt: Int64
        public var couponId: String
        public var index: Int32
        public var invoiceName: String?
        public var description: String?
        public var percentage: Double?
        public var amount: Int64?
        public var quantity: Int32?
        public var currencyCode: String?
        public var period: Int32?
        public var periodUnit: Chargebee.Subscription.Discounts.PeriodUnit?
        public var itemPriceId: String?
        public var applyTill: Int64?
        public var appliedCount: Int32?

        public init(
            id: String,
            type: Chargebee.Subscription.Discounts.TypeValue,
            durationType: Chargebee.Subscription.Discounts.DurationType,
            includedInMrr: Bool,
            applyOn: Chargebee.Subscription.Discounts.ApplyOn,
            createdAt: Int64,
            couponId: String,
            index: Int32,
            invoiceName: String? = nil,
            description: String? = nil,
            percentage: Double? = nil,
            amount: Int64? = nil,
            quantity: Int32? = nil,
            currencyCode: String? = nil,
            period: Int32? = nil,
            periodUnit: Chargebee.Subscription.Discounts.PeriodUnit? = nil,
            itemPriceId: String? = nil,
            applyTill: Int64? = nil,
            appliedCount: Int32? = nil
        ) {
            self.id = id
            self.type = type
            self.durationType = durationType
            self.includedInMrr = includedInMrr
            self.applyOn = applyOn
            self.createdAt = createdAt
            self.couponId = couponId
            self.index = index
            self.invoiceName = invoiceName
            self.description = description
            self.percentage = percentage
            self.amount = amount
            self.quantity = quantity
            self.currencyCode = currencyCode
            self.period = period
            self.periodUnit = periodUnit
            self.itemPriceId = itemPriceId
            self.applyTill = applyTill
            self.appliedCount = appliedCount
        }
    }
}
