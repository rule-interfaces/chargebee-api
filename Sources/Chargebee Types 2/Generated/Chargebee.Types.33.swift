public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Preference: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var preferenceGroup: Chargebee.Preference.PreferenceGroup
        public var value: String
        public var level: Int32?
        public var allowOverrideInInterface: Bool?
        public var allowOverrideInApi: Bool?
        public var modifiedAt: Int64?
        public var criteria: [Chargebee.Preference.Criteria]?

        public init(
            id: String,
            preferenceGroup: Chargebee.Preference.PreferenceGroup,
            value: String,
            level: Int32? = nil,
            allowOverrideInInterface: Bool? = nil,
            allowOverrideInApi: Bool? = nil,
            modifiedAt: Int64? = nil,
            criteria: [Chargebee.Preference.Criteria]? = nil
        ) {
            self.id = id
            self.preferenceGroup = preferenceGroup
            self.value = value
            self.level = level
            self.allowOverrideInInterface = allowOverrideInInterface
            self.allowOverrideInApi = allowOverrideInApi
            self.modifiedAt = modifiedAt
            self.criteria = criteria
        }
    }
}

extension Chargebee.Preference.PreferenceGroup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unbilled_charges": .unbilledCharges
            case "update_subscriptions": .updateSubscriptions
            case "backdating_subscriptions_and_invoices": .backdatingSubscriptionsAndInvoices
            case "subscription_reactivation": .subscriptionReactivation
            case "trial_end_actions": .trialEndActions
            case "flexible_monthly_recurring_revenue": .flexibleMonthlyRecurringRevenue
            case "pause_subscription": .pauseSubscription
            case "sub_cancelation": .subCancelation
            case "gift_subscription": .giftSubscription
            case "account_hierarchy": .accountHierarchy
            case "billing_coupon_preferences": .billingCouponPreferences
            case "price_override": .priceOverride
            case "contract_terms": .contractTerms
            case "consolidated_invoicing": .consolidatedInvoicing
            case "advanced_invoices": .advancedInvoices
            case "auto_adjust_low_amount_due_invoices": .autoAdjustLowAmountDueInvoices
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unbilledCharges: "unbilled_charges"
        case .updateSubscriptions: "update_subscriptions"
        case .backdatingSubscriptionsAndInvoices: "backdating_subscriptions_and_invoices"
        case .subscriptionReactivation: "subscription_reactivation"
        case .trialEndActions: "trial_end_actions"
        case .flexibleMonthlyRecurringRevenue: "flexible_monthly_recurring_revenue"
        case .pauseSubscription: "pause_subscription"
        case .subCancelation: "sub_cancelation"
        case .giftSubscription: "gift_subscription"
        case .accountHierarchy: "account_hierarchy"
        case .billingCouponPreferences: "billing_coupon_preferences"
        case .priceOverride: "price_override"
        case .contractTerms: "contract_terms"
        case .consolidatedInvoicing: "consolidated_invoicing"
        case .advancedInvoices: "advanced_invoices"
        case .autoAdjustLowAmountDueInvoices: "auto_adjust_low_amount_due_invoices"
        case .other(let value): value
        }
    }
}

extension Chargebee.Preference.Criteria.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "in": .`in`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .`in`: "in"
        case .other(let value): value
        }
    }
}

extension Chargebee.Preference.Criteria {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case `in`
        case other(String)
    }
}

extension Chargebee.Preference {
    public enum PreferenceGroup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unbilledCharges
        case updateSubscriptions
        case backdatingSubscriptionsAndInvoices
        case subscriptionReactivation
        case trialEndActions
        case flexibleMonthlyRecurringRevenue
        case pauseSubscription
        case subCancelation
        case giftSubscription
        case accountHierarchy
        case billingCouponPreferences
        case priceOverride
        case contractTerms
        case consolidatedInvoicing
        case advancedInvoices
        case autoAdjustLowAmountDueInvoices
        case other(String)
    }
}

extension Chargebee.Preference {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Criteria: Hashable, Sendable, JSON.Coded {
        public var operand: String?
        public var `operator`: Chargebee.Preference.Criteria.Operator?
        public var values: [String]?

        public init(operand: String? = nil, operator: Chargebee.Preference.Criteria.Operator? = nil, values: [String]? = nil) {
            self.operand = operand
            self.`operator` = `operator`
            self.values = values
        }
    }
}
