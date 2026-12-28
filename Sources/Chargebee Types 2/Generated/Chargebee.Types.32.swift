public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreferenceDefinition: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var preferenceGroup: Chargebee.PreferenceDefinition.PreferenceGroup
        public var mainGroup: String
        public var subGroup: String
        public var description: String
        public var accessMode: Chargebee.PreferenceDefinition.AccessMode
        public var overridableInInterface: Bool
        public var overridableInApi: Bool
        public var applicabilityOperator: Chargebee.PreferenceDefinition.ApplicabilityOperator?
        public var applicability: [Chargebee.PreferenceDefinition.Applicability]?
        public var valueSchema: Chargebee.PreferenceDefinition.ValueSchema?
        public var criteriaSchema: [Chargebee.PreferenceDefinition.CriteriaSchema]?

        public init(
            id: String,
            preferenceGroup: Chargebee.PreferenceDefinition.PreferenceGroup,
            mainGroup: String,
            subGroup: String,
            description: String,
            accessMode: Chargebee.PreferenceDefinition.AccessMode,
            overridableInInterface: Bool,
            overridableInApi: Bool,
            applicabilityOperator: Chargebee.PreferenceDefinition.ApplicabilityOperator? = nil,
            applicability: [Chargebee.PreferenceDefinition.Applicability]? = nil,
            valueSchema: Chargebee.PreferenceDefinition.ValueSchema? = nil,
            criteriaSchema: [Chargebee.PreferenceDefinition.CriteriaSchema]? = nil
        ) {
            self.id = id
            self.preferenceGroup = preferenceGroup
            self.mainGroup = mainGroup
            self.subGroup = subGroup
            self.description = description
            self.accessMode = accessMode
            self.overridableInInterface = overridableInInterface
            self.overridableInApi = overridableInApi
            self.applicabilityOperator = applicabilityOperator
            self.applicability = applicability
            self.valueSchema = valueSchema
            self.criteriaSchema = criteriaSchema
        }
    }
}

extension Chargebee.PreferenceDefinition.PreferenceGroup {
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

extension Chargebee.PreferenceDefinition.AccessMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "read_write": .readWrite
            case "read_only": .readOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .readWrite: "read_write"
        case .readOnly: "read_only"
        case .other(let value): value
        }
    }
}

extension Chargebee.PreferenceDefinition.ApplicabilityOperator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "and": .and
            case "or": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "and"
        case .or: "or"
        case .other(let value): value
        }
    }
}

extension Chargebee.PreferenceDefinition.Applicability.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "is": .`is`
            case "in": .`in`
            case "contains": .contains
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`is`: "is"
        case .`in`: "in"
        case .contains: "contains"
        case .other(let value): value
        }
    }
}

extension Chargebee.PreferenceDefinition.Applicability {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case `in`
        case contains
        case other(String)
    }
}

extension Chargebee.PreferenceDefinition.ValueSchema.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "boolean": .boolean
            case "string": .string
            case "numeric": .numeric
            case "timestamp": .timestamp
            case "date": .date
            case "list": .list
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boolean: "boolean"
        case .string: "string"
        case .numeric: "numeric"
        case .timestamp: "timestamp"
        case .date: "date"
        case .list: "list"
        case .other(let value): value
        }
    }
}

extension Chargebee.PreferenceDefinition.ValueSchema.Items.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "boolean": .boolean
            case "string": .string
            case "numeric": .numeric
            case "timestamp": .timestamp
            case "date": .date
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boolean: "boolean"
        case .string: "string"
        case .numeric: "numeric"
        case .timestamp: "timestamp"
        case .date: "date"
        case .other(let value): value
        }
    }
}

extension Chargebee.PreferenceDefinition.ValueSchema.Items {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case string
        case numeric
        case timestamp
        case date
        case other(String)
    }
}

extension Chargebee.PreferenceDefinition.ValueSchema.Items {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowedValues: Hashable, Sendable, JSON.Coded {
        public var value: String?
        public var description: String?

        public init(value: String? = nil, description: String? = nil) {
            self.value = value
            self.description = description
        }
    }
}

extension Chargebee.PreferenceDefinition.ValueSchema {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case string
        case numeric
        case timestamp
        case date
        case list
        case other(String)
    }
}

extension Chargebee.PreferenceDefinition.ValueSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowedValues: Hashable, Sendable, JSON.Coded {
        public var value: String?
        public var description: String?

        public init(value: String? = nil, description: String? = nil) {
            self.value = value
            self.description = description
        }
    }
}

extension Chargebee.PreferenceDefinition.ValueSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var type: Chargebee.PreferenceDefinition.ValueSchema.Items.TypeValue?
        public var minValue: Int64?
        public var maxValue: Int64?
        public var minChars: Int32?
        public var maxChars: Int32?
        public var allowedValues: [Chargebee.PreferenceDefinition.ValueSchema.Items.AllowedValues]?

        public init(
            type: Chargebee.PreferenceDefinition.ValueSchema.Items.TypeValue? = nil,
            minValue: Int64? = nil,
            maxValue: Int64? = nil,
            minChars: Int32? = nil,
            maxChars: Int32? = nil,
            allowedValues: [Chargebee.PreferenceDefinition.ValueSchema.Items.AllowedValues]? = nil
        ) {
            self.type = type
            self.minValue = minValue
            self.maxValue = maxValue
            self.minChars = minChars
            self.maxChars = maxChars
            self.allowedValues = allowedValues
        }
    }
}

extension Chargebee.PreferenceDefinition.CriteriaSchema.AllowedOperator {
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

extension Chargebee.PreferenceDefinition.CriteriaSchema.ValueSchema.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "boolean": .boolean
            case "string": .string
            case "numeric": .numeric
            case "timestamp": .timestamp
            case "date": .date
            case "list": .list
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boolean: "boolean"
        case .string: "string"
        case .numeric: "numeric"
        case .timestamp: "timestamp"
        case .date: "date"
        case .list: "list"
        case .other(let value): value
        }
    }
}

extension Chargebee.PreferenceDefinition.CriteriaSchema.ValueSchema.Items.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "boolean": .boolean
            case "string": .string
            case "numeric": .numeric
            case "timestamp": .timestamp
            case "date": .date
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boolean: "boolean"
        case .string: "string"
        case .numeric: "numeric"
        case .timestamp: "timestamp"
        case .date: "date"
        case .other(let value): value
        }
    }
}

extension Chargebee.PreferenceDefinition.CriteriaSchema.ValueSchema.Items {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case string
        case numeric
        case timestamp
        case date
        case other(String)
    }
}

extension Chargebee.PreferenceDefinition.CriteriaSchema.ValueSchema.Items {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowedValues: Hashable, Sendable, JSON.Coded {
        public var value: String?
        public var description: String?

        public init(value: String? = nil, description: String? = nil) {
            self.value = value
            self.description = description
        }
    }
}

extension Chargebee.PreferenceDefinition.CriteriaSchema.ValueSchema {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case string
        case numeric
        case timestamp
        case date
        case list
        case other(String)
    }
}

extension Chargebee.PreferenceDefinition.CriteriaSchema.ValueSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowedValues: Hashable, Sendable, JSON.Coded {
        public var value: String?
        public var description: String?

        public init(value: String? = nil, description: String? = nil) {
            self.value = value
            self.description = description
        }
    }
}

extension Chargebee.PreferenceDefinition.CriteriaSchema.ValueSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var type: Chargebee.PreferenceDefinition.CriteriaSchema.ValueSchema.Items.TypeValue?
        public var minValue: Int64?
        public var maxValue: Int64?
        public var minChars: Int32?
        public var maxChars: Int32?
        public var allowedValues: [Chargebee.PreferenceDefinition.CriteriaSchema.ValueSchema.Items.AllowedValues]?

        public init(
            type: Chargebee.PreferenceDefinition.CriteriaSchema.ValueSchema.Items.TypeValue? = nil,
            minValue: Int64? = nil,
            maxValue: Int64? = nil,
            minChars: Int32? = nil,
            maxChars: Int32? = nil,
            allowedValues: [Chargebee.PreferenceDefinition.CriteriaSchema.ValueSchema.Items.AllowedValues]? = nil
        ) {
            self.type = type
            self.minValue = minValue
            self.maxValue = maxValue
            self.minChars = minChars
            self.maxChars = maxChars
            self.allowedValues = allowedValues
        }
    }
}

extension Chargebee.PreferenceDefinition.CriteriaSchema {
    public enum AllowedOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `is`
        case `in`
        case other(String)
    }
}

extension Chargebee.PreferenceDefinition.CriteriaSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValueSchema: Hashable, Sendable, JSON.Coded {
        public var type: Chargebee.PreferenceDefinition.CriteriaSchema.ValueSchema.TypeValue?
        public var minValue: Int64?
        public var maxValue: Int64?
        public var minChars: Int32?
        public var maxChars: Int32?
        public var minSize: Int32?
        public var maxSize: Int32?
        public var allowedValues: [Chargebee.PreferenceDefinition.CriteriaSchema.ValueSchema.AllowedValues]?
        public var items: Chargebee.PreferenceDefinition.CriteriaSchema.ValueSchema.Items?

        public init(
            type: Chargebee.PreferenceDefinition.CriteriaSchema.ValueSchema.TypeValue? = nil,
            minValue: Int64? = nil,
            maxValue: Int64? = nil,
            minChars: Int32? = nil,
            maxChars: Int32? = nil,
            minSize: Int32? = nil,
            maxSize: Int32? = nil,
            allowedValues: [Chargebee.PreferenceDefinition.CriteriaSchema.ValueSchema.AllowedValues]? = nil,
            items: Chargebee.PreferenceDefinition.CriteriaSchema.ValueSchema.Items? = nil
        ) {
            self.type = type
            self.minValue = minValue
            self.maxValue = maxValue
            self.minChars = minChars
            self.maxChars = maxChars
            self.minSize = minSize
            self.maxSize = maxSize
            self.allowedValues = allowedValues
            self.items = items
        }
    }
}

extension Chargebee.PreferenceDefinition {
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

extension Chargebee.PreferenceDefinition {
    public enum AccessMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case readWrite
        case readOnly
        case other(String)
    }
}

extension Chargebee.PreferenceDefinition {
    public enum ApplicabilityOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}

extension Chargebee.PreferenceDefinition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Applicability: Hashable, Sendable, JSON.Coded {
        public var preference: String?
        public var `operator`: Chargebee.PreferenceDefinition.Applicability.Operator?
        public var values: [String]?

        public init(preference: String? = nil, operator: Chargebee.PreferenceDefinition.Applicability.Operator? = nil, values: [String]? = nil) {
            self.preference = preference
            self.`operator` = `operator`
            self.values = values
        }
    }
}

extension Chargebee.PreferenceDefinition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValueSchema: Hashable, Sendable, JSON.Coded {
        public var type: Chargebee.PreferenceDefinition.ValueSchema.TypeValue
        public var minValue: Int64?
        public var maxValue: Int64?
        public var minChars: Int32?
        public var maxChars: Int32?
        public var minSize: Int32?
        public var maxSize: Int32?
        public var allowedValues: [Chargebee.PreferenceDefinition.ValueSchema.AllowedValues]?
        public var items: Chargebee.PreferenceDefinition.ValueSchema.Items?

        public init(
            type: Chargebee.PreferenceDefinition.ValueSchema.TypeValue,
            minValue: Int64? = nil,
            maxValue: Int64? = nil,
            minChars: Int32? = nil,
            maxChars: Int32? = nil,
            minSize: Int32? = nil,
            maxSize: Int32? = nil,
            allowedValues: [Chargebee.PreferenceDefinition.ValueSchema.AllowedValues]? = nil,
            items: Chargebee.PreferenceDefinition.ValueSchema.Items? = nil
        ) {
            self.type = type
            self.minValue = minValue
            self.maxValue = maxValue
            self.minChars = minChars
            self.maxChars = maxChars
            self.minSize = minSize
            self.maxSize = maxSize
            self.allowedValues = allowedValues
            self.items = items
        }
    }
}

extension Chargebee.PreferenceDefinition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CriteriaSchema: Hashable, Sendable, JSON.Coded {
        public var operand: String?
        public var allowedOperator: [Chargebee.PreferenceDefinition.CriteriaSchema.AllowedOperator]?
        public var valueSchema: Chargebee.PreferenceDefinition.CriteriaSchema.ValueSchema?

        public init(
            operand: String? = nil,
            allowedOperator: [Chargebee.PreferenceDefinition.CriteriaSchema.AllowedOperator]? = nil,
            valueSchema: Chargebee.PreferenceDefinition.CriteriaSchema.ValueSchema? = nil
        ) {
            self.operand = operand
            self.allowedOperator = allowedOperator
            self.valueSchema = valueSchema
        }
    }
}
