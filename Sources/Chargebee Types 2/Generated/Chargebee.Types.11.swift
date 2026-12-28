public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuotedRamp: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var lineItems: [Chargebee.QuotedRamp.LineItems]?
        public var discounts: [Chargebee.QuotedRamp.Discounts]?
        public var itemTiers: [Chargebee.QuotedRamp.ItemTiers]?
        public var couponApplicabilityMappings: [Chargebee.QuotedRamp.CouponApplicabilityMappings]?

        public init(
            id: String,
            lineItems: [Chargebee.QuotedRamp.LineItems]? = nil,
            discounts: [Chargebee.QuotedRamp.Discounts]? = nil,
            itemTiers: [Chargebee.QuotedRamp.ItemTiers]? = nil,
            couponApplicabilityMappings: [Chargebee.QuotedRamp.CouponApplicabilityMappings]? = nil
        ) {
            self.id = id
            self.lineItems = lineItems
            self.discounts = discounts
            self.itemTiers = itemTiers
            self.couponApplicabilityMappings = couponApplicabilityMappings
        }
    }
}

extension Chargebee.QuotedRamp.LineItems.ItemType {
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

extension Chargebee.QuotedRamp.LineItems.BillingPeriodUnit {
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

extension Chargebee.QuotedRamp.LineItems.ChargeOnEvent {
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

extension Chargebee.QuotedRamp.LineItems.ChargeOnOption {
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

extension Chargebee.QuotedRamp.LineItems {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plan
        case addon
        case charge
        case other(String)
    }
}

extension Chargebee.QuotedRamp.LineItems {
    public enum BillingPeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension Chargebee.QuotedRamp.LineItems {
    public enum ChargeOnEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscriptionCreation
        case subscriptionTrialStart
        case planActivation
        case subscriptionActivation
        case contractTermination
        case other(String)
    }
}

extension Chargebee.QuotedRamp.LineItems {
    public enum ChargeOnOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediately
        case onEvent
        case other(String)
    }
}

extension Chargebee.QuotedRamp.Discounts.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed_amount": .fixedAmount
            case "percentage": .percentage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedAmount: "fixed_amount"
        case .percentage: "percentage"
        case .other(let value): value
        }
    }
}

extension Chargebee.QuotedRamp.Discounts.DurationType {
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

extension Chargebee.QuotedRamp.Discounts.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "item_level_coupon": .itemLevelCoupon
            case "document_level_coupon": .documentLevelCoupon
            case "item_level_discount": .itemLevelDiscount
            case "document_level_discount": .documentLevelDiscount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .itemLevelCoupon: "item_level_coupon"
        case .documentLevelCoupon: "document_level_coupon"
        case .itemLevelDiscount: "item_level_discount"
        case .documentLevelDiscount: "document_level_discount"
        case .other(let value): value
        }
    }
}

extension Chargebee.QuotedRamp.Discounts.PeriodUnit {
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

extension Chargebee.QuotedRamp.Discounts.ApplyOn {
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

extension Chargebee.QuotedRamp.Discounts {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentage
        case other(String)
    }
}

extension Chargebee.QuotedRamp.Discounts {
    public enum DurationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneTime
        case forever
        case limitedPeriod
        case other(String)
    }
}

extension Chargebee.QuotedRamp.Discounts {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case itemLevelCoupon
        case documentLevelCoupon
        case itemLevelDiscount
        case documentLevelDiscount
        case other(String)
    }
}

extension Chargebee.QuotedRamp.Discounts {
    public enum PeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension Chargebee.QuotedRamp.Discounts {
    public enum ApplyOn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoiceAmount
        case specificItemPrice
        case other(String)
    }
}

extension Chargebee.QuotedRamp.ItemTiers.PricingType {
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

extension Chargebee.QuotedRamp.ItemTiers {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perUnit
        case flatFee
        case package
        case other(String)
    }
}

extension Chargebee.QuotedRamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var itemPriceId: String
        public var itemType: Chargebee.QuotedRamp.LineItems.ItemType
        public var quantity: Int32?
        public var quantityInDecimal: String?
        public var unitPrice: Int64?
        public var unitPriceInDecimal: String?
        public var amount: Int64?
        public var amountInDecimal: String?
        public var billingPeriod: Int32?
        public var billingPeriodUnit: Chargebee.QuotedRamp.LineItems.BillingPeriodUnit?
        public var freeQuantity: Int32?
        public var freeQuantityInDecimal: String?
        public var billingCycles: Int32?
        public var servicePeriodDays: Int32?
        public var chargeOnEvent: Chargebee.QuotedRamp.LineItems.ChargeOnEvent?
        public var chargeOnce: Bool?
        public var chargeOnOption: Chargebee.QuotedRamp.LineItems.ChargeOnOption?
        public var startDate: Int64?
        public var endDate: Int64?
        public var rampTierId: String?
        public var discountPerBillingCycle: Int64?
        public var discountPerBillingCycleInDecimal: String?
        public var itemLevelDiscountPerBillingCycle: Int64?
        public var itemLevelDiscountPerBillingCycleInDecimal: String?
        public var amountPerBillingCycle: Int64?
        public var amountPerBillingCycleInDecimal: String?
        public var netAmountPerBillingCycle: Int64?
        public var netAmountPerBillingCycleInDecimal: String?
        public var description: String?

        public init(
            itemPriceId: String,
            itemType: Chargebee.QuotedRamp.LineItems.ItemType,
            quantity: Int32? = nil,
            quantityInDecimal: String? = nil,
            unitPrice: Int64? = nil,
            unitPriceInDecimal: String? = nil,
            amount: Int64? = nil,
            amountInDecimal: String? = nil,
            billingPeriod: Int32? = nil,
            billingPeriodUnit: Chargebee.QuotedRamp.LineItems.BillingPeriodUnit? = nil,
            freeQuantity: Int32? = nil,
            freeQuantityInDecimal: String? = nil,
            billingCycles: Int32? = nil,
            servicePeriodDays: Int32? = nil,
            chargeOnEvent: Chargebee.QuotedRamp.LineItems.ChargeOnEvent? = nil,
            chargeOnce: Bool? = nil,
            chargeOnOption: Chargebee.QuotedRamp.LineItems.ChargeOnOption? = nil,
            startDate: Int64? = nil,
            endDate: Int64? = nil,
            rampTierId: String? = nil,
            discountPerBillingCycle: Int64? = nil,
            discountPerBillingCycleInDecimal: String? = nil,
            itemLevelDiscountPerBillingCycle: Int64? = nil,
            itemLevelDiscountPerBillingCycleInDecimal: String? = nil,
            amountPerBillingCycle: Int64? = nil,
            amountPerBillingCycleInDecimal: String? = nil,
            netAmountPerBillingCycle: Int64? = nil,
            netAmountPerBillingCycleInDecimal: String? = nil,
            description: String? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.itemType = itemType
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.unitPrice = unitPrice
            self.unitPriceInDecimal = unitPriceInDecimal
            self.amount = amount
            self.amountInDecimal = amountInDecimal
            self.billingPeriod = billingPeriod
            self.billingPeriodUnit = billingPeriodUnit
            self.freeQuantity = freeQuantity
            self.freeQuantityInDecimal = freeQuantityInDecimal
            self.billingCycles = billingCycles
            self.servicePeriodDays = servicePeriodDays
            self.chargeOnEvent = chargeOnEvent
            self.chargeOnce = chargeOnce
            self.chargeOnOption = chargeOnOption
            self.startDate = startDate
            self.endDate = endDate
            self.rampTierId = rampTierId
            self.discountPerBillingCycle = discountPerBillingCycle
            self.discountPerBillingCycleInDecimal = discountPerBillingCycleInDecimal
            self.itemLevelDiscountPerBillingCycle = itemLevelDiscountPerBillingCycle
            self.itemLevelDiscountPerBillingCycleInDecimal = itemLevelDiscountPerBillingCycleInDecimal
            self.amountPerBillingCycle = amountPerBillingCycle
            self.amountPerBillingCycleInDecimal = amountPerBillingCycleInDecimal
            self.netAmountPerBillingCycle = netAmountPerBillingCycle
            self.netAmountPerBillingCycleInDecimal = netAmountPerBillingCycleInDecimal
            self.description = description
        }
    }
}

extension Chargebee.QuotedRamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Chargebee.QuotedRamp.Discounts.TypeValue
        public var durationType: Chargebee.QuotedRamp.Discounts.DurationType
        public var entityType: Chargebee.QuotedRamp.Discounts.EntityType
        public var includedInMrr: Bool
        public var applyOn: Chargebee.QuotedRamp.Discounts.ApplyOn
        public var createdAt: Int64
        public var invoiceName: String?
        public var percentage: Double?
        public var amount: Int64?
        public var entityId: String?
        public var period: Int32?
        public var periodUnit: Chargebee.QuotedRamp.Discounts.PeriodUnit?
        public var itemPriceId: String?
        public var updatedAt: Int64?
        public var startDate: Int64?
        public var endDate: Int64?

        public init(
            id: String,
            type: Chargebee.QuotedRamp.Discounts.TypeValue,
            durationType: Chargebee.QuotedRamp.Discounts.DurationType,
            entityType: Chargebee.QuotedRamp.Discounts.EntityType,
            includedInMrr: Bool,
            applyOn: Chargebee.QuotedRamp.Discounts.ApplyOn,
            createdAt: Int64,
            invoiceName: String? = nil,
            percentage: Double? = nil,
            amount: Int64? = nil,
            entityId: String? = nil,
            period: Int32? = nil,
            periodUnit: Chargebee.QuotedRamp.Discounts.PeriodUnit? = nil,
            itemPriceId: String? = nil,
            updatedAt: Int64? = nil,
            startDate: Int64? = nil,
            endDate: Int64? = nil
        ) {
            self.id = id
            self.type = type
            self.durationType = durationType
            self.entityType = entityType
            self.includedInMrr = includedInMrr
            self.applyOn = applyOn
            self.createdAt = createdAt
            self.invoiceName = invoiceName
            self.percentage = percentage
            self.amount = amount
            self.entityId = entityId
            self.period = period
            self.periodUnit = periodUnit
            self.itemPriceId = itemPriceId
            self.updatedAt = updatedAt
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

extension Chargebee.QuotedRamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemTiers: Hashable, Sendable, JSON.Coded {
        public var itemPriceId: String
        public var startingUnit: Int32
        public var price: Int64
        public var endingUnit: Int32?
        public var startingUnitInDecimal: String?
        public var endingUnitInDecimal: String?
        public var priceInDecimal: String?
        public var rampTierId: String?
        public var pricingType: Chargebee.QuotedRamp.ItemTiers.PricingType?
        public var packageSize: Int32?

        public init(
            itemPriceId: String,
            startingUnit: Int32,
            price: Int64,
            endingUnit: Int32? = nil,
            startingUnitInDecimal: String? = nil,
            endingUnitInDecimal: String? = nil,
            priceInDecimal: String? = nil,
            rampTierId: String? = nil,
            pricingType: Chargebee.QuotedRamp.ItemTiers.PricingType? = nil,
            packageSize: Int32? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.startingUnit = startingUnit
            self.price = price
            self.endingUnit = endingUnit
            self.startingUnitInDecimal = startingUnitInDecimal
            self.endingUnitInDecimal = endingUnitInDecimal
            self.priceInDecimal = priceInDecimal
            self.rampTierId = rampTierId
            self.pricingType = pricingType
            self.packageSize = packageSize
        }
    }
}

extension Chargebee.QuotedRamp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CouponApplicabilityMappings: Hashable, Sendable, JSON.Coded {
        public var couponId: String?
        public var applicableItemPriceIds: [String]?

        public init(couponId: String? = nil, applicableItemPriceIds: [String]? = nil) {
            self.couponId = couponId
            self.applicableItemPriceIds = applicableItemPriceIds
        }
    }
}
