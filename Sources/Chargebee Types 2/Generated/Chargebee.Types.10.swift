public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotedSubscription: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var billingPeriod: Int32?
        public var billingPeriodUnit: Chargebee.QuotedSubscription.BillingPeriodUnit?
        public var startDate: Int64?
        public var trialEnd: Int64?
        public var remainingBillingCycles: Int32?
        public var poNumber: String?
        public var autoCollection: Chargebee.QuotedSubscription.AutoCollection?
        public var planQuantityInDecimal: String?
        public var planUnitPriceInDecimal: String?
        public var changesScheduledAt: Int64?
        public var changeOption: Chargebee.QuotedSubscription.ChangeOption?
        public var freePeriod: Int32?
        public var freePeriodUnit: Chargebee.QuotedSubscription.FreePeriodUnit?
        public var contractTermBillingCycleOnRenewal: Int32?
        public var coupons: [Chargebee.QuotedSubscription.Coupons]?
        public var discounts: [Chargebee.QuotedSubscription.Discounts]?
        public var subscriptionItems: [Chargebee.QuotedSubscription.SubscriptionItems]?
        public var itemTiers: [Chargebee.QuotedSubscription.ItemTiers]?
        public var quotedContractTerm: Chargebee.QuotedSubscription.QuotedContractTerm?

        public init(
            id: String,
            billingPeriod: Int32? = nil,
            billingPeriodUnit: Chargebee.QuotedSubscription.BillingPeriodUnit? = nil,
            startDate: Int64? = nil,
            trialEnd: Int64? = nil,
            remainingBillingCycles: Int32? = nil,
            poNumber: String? = nil,
            autoCollection: Chargebee.QuotedSubscription.AutoCollection? = nil,
            planQuantityInDecimal: String? = nil,
            planUnitPriceInDecimal: String? = nil,
            changesScheduledAt: Int64? = nil,
            changeOption: Chargebee.QuotedSubscription.ChangeOption? = nil,
            freePeriod: Int32? = nil,
            freePeriodUnit: Chargebee.QuotedSubscription.FreePeriodUnit? = nil,
            contractTermBillingCycleOnRenewal: Int32? = nil,
            coupons: [Chargebee.QuotedSubscription.Coupons]? = nil,
            discounts: [Chargebee.QuotedSubscription.Discounts]? = nil,
            subscriptionItems: [Chargebee.QuotedSubscription.SubscriptionItems]? = nil,
            itemTiers: [Chargebee.QuotedSubscription.ItemTiers]? = nil,
            quotedContractTerm: Chargebee.QuotedSubscription.QuotedContractTerm? = nil
        ) {
            self.id = id
            self.billingPeriod = billingPeriod
            self.billingPeriodUnit = billingPeriodUnit
            self.startDate = startDate
            self.trialEnd = trialEnd
            self.remainingBillingCycles = remainingBillingCycles
            self.poNumber = poNumber
            self.autoCollection = autoCollection
            self.planQuantityInDecimal = planQuantityInDecimal
            self.planUnitPriceInDecimal = planUnitPriceInDecimal
            self.changesScheduledAt = changesScheduledAt
            self.changeOption = changeOption
            self.freePeriod = freePeriod
            self.freePeriodUnit = freePeriodUnit
            self.contractTermBillingCycleOnRenewal = contractTermBillingCycleOnRenewal
            self.coupons = coupons
            self.discounts = discounts
            self.subscriptionItems = subscriptionItems
            self.itemTiers = itemTiers
            self.quotedContractTerm = quotedContractTerm
        }
    }
}

extension Chargebee.QuotedSubscription.BillingPeriodUnit {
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

extension Chargebee.QuotedSubscription.AutoCollection {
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

extension Chargebee.QuotedSubscription.ChangeOption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "end_of_term": .endOfTerm
            case "specific_date": .specificDate
            case "immediately": .immediately
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .endOfTerm: "end_of_term"
        case .specificDate: "specific_date"
        case .immediately: "immediately"
        case .other(let value): value
        }
    }
}

extension Chargebee.QuotedSubscription.FreePeriodUnit {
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

extension Chargebee.QuotedSubscription.Discounts.TypeValue {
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

extension Chargebee.QuotedSubscription.Discounts.DurationType {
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

extension Chargebee.QuotedSubscription.Discounts.PeriodUnit {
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

extension Chargebee.QuotedSubscription.Discounts.ApplyOn {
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

extension Chargebee.QuotedSubscription.Discounts {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentage
        case offerQuantity
        case other(String)
    }
}

extension Chargebee.QuotedSubscription.Discounts {
    public enum DurationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneTime
        case forever
        case limitedPeriod
        case other(String)
    }
}

extension Chargebee.QuotedSubscription.Discounts {
    public enum PeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension Chargebee.QuotedSubscription.Discounts {
    public enum ApplyOn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoiceAmount
        case specificItemPrice
        case other(String)
    }
}

extension Chargebee.QuotedSubscription.SubscriptionItems.ItemType {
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

extension Chargebee.QuotedSubscription.SubscriptionItems.BillingPeriodUnit {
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

extension Chargebee.QuotedSubscription.SubscriptionItems.ChargeOnEvent {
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

extension Chargebee.QuotedSubscription.SubscriptionItems.ChargeOnOption {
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

extension Chargebee.QuotedSubscription.SubscriptionItems.ProrationType {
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

extension Chargebee.QuotedSubscription.SubscriptionItems.UsageAccumulationResetFrequency {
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

extension Chargebee.QuotedSubscription.SubscriptionItems {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plan
        case addon
        case charge
        case other(String)
    }
}

extension Chargebee.QuotedSubscription.SubscriptionItems {
    public enum BillingPeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension Chargebee.QuotedSubscription.SubscriptionItems {
    public enum ChargeOnEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscriptionCreation
        case subscriptionTrialStart
        case planActivation
        case subscriptionActivation
        case contractTermination
        case other(String)
    }
}

extension Chargebee.QuotedSubscription.SubscriptionItems {
    public enum ChargeOnOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediately
        case onEvent
        case other(String)
    }
}

extension Chargebee.QuotedSubscription.SubscriptionItems {
    public enum ProrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullTerm
        case partialTerm
        case none
        case other(String)
    }
}

extension Chargebee.QuotedSubscription.SubscriptionItems {
    public enum UsageAccumulationResetFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case never
        case subscriptionBillingFrequency
        case other(String)
    }
}

extension Chargebee.QuotedSubscription.ItemTiers.PricingType {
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

extension Chargebee.QuotedSubscription.ItemTiers {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perUnit
        case flatFee
        case package
        case other(String)
    }
}

extension Chargebee.QuotedSubscription.QuotedContractTerm.ActionAtTermEnd {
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

extension Chargebee.QuotedSubscription.QuotedContractTerm {
    public enum ActionAtTermEnd: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
        case renewOnce
        case other(String)
    }
}

extension Chargebee.QuotedSubscription {
    public enum BillingPeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension Chargebee.QuotedSubscription {
    public enum AutoCollection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Chargebee.QuotedSubscription {
    public enum ChangeOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case endOfTerm
        case specificDate
        case immediately
        case other(String)
    }
}

extension Chargebee.QuotedSubscription {
    public enum FreePeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension Chargebee.QuotedSubscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Coupons: Hashable, Sendable, JSON.Coded {
        public var couponId: String

        public init(couponId: String) {
            self.couponId = couponId
        }
    }
}

extension Chargebee.QuotedSubscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Chargebee.QuotedSubscription.Discounts.TypeValue
        public var durationType: Chargebee.QuotedSubscription.Discounts.DurationType
        public var includedInMrr: Bool
        public var applyOn: Chargebee.QuotedSubscription.Discounts.ApplyOn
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
        public var periodUnit: Chargebee.QuotedSubscription.Discounts.PeriodUnit?
        public var itemPriceId: String?
        public var applyTill: Int64?
        public var appliedCount: Int32?

        public init(
            id: String,
            type: Chargebee.QuotedSubscription.Discounts.TypeValue,
            durationType: Chargebee.QuotedSubscription.Discounts.DurationType,
            includedInMrr: Bool,
            applyOn: Chargebee.QuotedSubscription.Discounts.ApplyOn,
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
            periodUnit: Chargebee.QuotedSubscription.Discounts.PeriodUnit? = nil,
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

extension Chargebee.QuotedSubscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionItems: Hashable, Sendable, JSON.Coded {
        public var itemPriceId: String
        public var itemType: Chargebee.QuotedSubscription.SubscriptionItems.ItemType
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
        public var billingPeriodUnit: Chargebee.QuotedSubscription.SubscriptionItems.BillingPeriodUnit?
        public var freeQuantity: Int32?
        public var freeQuantityInDecimal: String?
        public var trialEnd: Int64?
        public var billingCycles: Int32?
        public var servicePeriodDays: Int32?
        public var chargeOnEvent: Chargebee.QuotedSubscription.SubscriptionItems.ChargeOnEvent?
        public var chargeOnce: Bool?
        public var chargeOnOption: Chargebee.QuotedSubscription.SubscriptionItems.ChargeOnOption?
        public var prorationType: Chargebee.QuotedSubscription.SubscriptionItems.ProrationType?
        public var usageAccumulationResetFrequency: Chargebee.QuotedSubscription.SubscriptionItems.UsageAccumulationResetFrequency?
        public var description: String?

        public init(
            itemPriceId: String,
            itemType: Chargebee.QuotedSubscription.SubscriptionItems.ItemType,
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
            billingPeriodUnit: Chargebee.QuotedSubscription.SubscriptionItems.BillingPeriodUnit? = nil,
            freeQuantity: Int32? = nil,
            freeQuantityInDecimal: String? = nil,
            trialEnd: Int64? = nil,
            billingCycles: Int32? = nil,
            servicePeriodDays: Int32? = nil,
            chargeOnEvent: Chargebee.QuotedSubscription.SubscriptionItems.ChargeOnEvent? = nil,
            chargeOnce: Bool? = nil,
            chargeOnOption: Chargebee.QuotedSubscription.SubscriptionItems.ChargeOnOption? = nil,
            prorationType: Chargebee.QuotedSubscription.SubscriptionItems.ProrationType? = nil,
            usageAccumulationResetFrequency: Chargebee.QuotedSubscription.SubscriptionItems.UsageAccumulationResetFrequency? = nil,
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

extension Chargebee.QuotedSubscription {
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
        public var pricingType: Chargebee.QuotedSubscription.ItemTiers.PricingType?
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
            pricingType: Chargebee.QuotedSubscription.ItemTiers.PricingType? = nil,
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

extension Chargebee.QuotedSubscription {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotedContractTerm: Hashable, Sendable, JSON.Coded {
        public var contractStart: Int64
        public var contractEnd: Int64
        public var billingCycle: Int32
        public var actionAtTermEnd: Chargebee.QuotedSubscription.QuotedContractTerm.ActionAtTermEnd
        public var totalContractValue: Int64
        public var cancellationCutoffPeriod: Int32?

        public init(
            contractStart: Int64,
            contractEnd: Int64,
            billingCycle: Int32,
            actionAtTermEnd: Chargebee.QuotedSubscription.QuotedContractTerm.ActionAtTermEnd,
            totalContractValue: Int64,
            cancellationCutoffPeriod: Int32? = nil
        ) {
            self.contractStart = contractStart
            self.contractEnd = contractEnd
            self.billingCycle = billingCycle
            self.actionAtTermEnd = actionAtTermEnd
            self.totalContractValue = totalContractValue
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
        }
    }
}
