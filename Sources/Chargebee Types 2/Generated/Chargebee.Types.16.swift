public import Chargebee_Types_1
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QuoteLineGroup: Hashable, Sendable, JSON.Coded {
        public var subTotal: Int64
        public var version: Int32?
        public var id: String?
        public var total: Int64?
        public var creditsApplied: Int64?
        public var amountPaid: Int64?
        public var amountDue: Int64?
        public var chargeEvent: Chargebee.QuoteLineGroup.ChargeEvent?
        public var billingCycleNumber: Int32?
        public var lineItems: [Chargebee.QuoteLineGroup.LineItems]?
        public var lineItemDiscounts: [Chargebee.QuoteLineGroup.LineItemDiscounts]?
        public var lineItemTaxes: [Chargebee.QuoteLineGroup.LineItemTaxes]?
        public var discounts: [Chargebee.QuoteLineGroup.Discounts]?
        public var taxes: [Chargebee.QuoteLineGroup.Taxes]?

        public init(
            subTotal: Int64,
            version: Int32? = nil,
            id: String? = nil,
            total: Int64? = nil,
            creditsApplied: Int64? = nil,
            amountPaid: Int64? = nil,
            amountDue: Int64? = nil,
            chargeEvent: Chargebee.QuoteLineGroup.ChargeEvent? = nil,
            billingCycleNumber: Int32? = nil,
            lineItems: [Chargebee.QuoteLineGroup.LineItems]? = nil,
            lineItemDiscounts: [Chargebee.QuoteLineGroup.LineItemDiscounts]? = nil,
            lineItemTaxes: [Chargebee.QuoteLineGroup.LineItemTaxes]? = nil,
            discounts: [Chargebee.QuoteLineGroup.Discounts]? = nil,
            taxes: [Chargebee.QuoteLineGroup.Taxes]? = nil
        ) {
            self.subTotal = subTotal
            self.version = version
            self.id = id
            self.total = total
            self.creditsApplied = creditsApplied
            self.amountPaid = amountPaid
            self.amountDue = amountDue
            self.chargeEvent = chargeEvent
            self.billingCycleNumber = billingCycleNumber
            self.lineItems = lineItems
            self.lineItemDiscounts = lineItemDiscounts
            self.lineItemTaxes = lineItemTaxes
            self.discounts = discounts
            self.taxes = taxes
        }
    }
}

extension Chargebee.QuoteLineGroup.ChargeEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "immediate": .immediate
            case "subscription_creation": .subscriptionCreation
            case "trial_start": .trialStart
            case "subscription_change": .subscriptionChange
            case "subscription_renewal": .subscriptionRenewal
            case "subscription_cancel": .subscriptionCancel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .immediate: "immediate"
        case .subscriptionCreation: "subscription_creation"
        case .trialStart: "trial_start"
        case .subscriptionChange: "subscription_change"
        case .subscriptionRenewal: "subscription_renewal"
        case .subscriptionCancel: "subscription_cancel"
        case .other(let value): value
        }
    }
}

extension Chargebee.QuoteLineGroup.LineItems.PricingModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "flat_fee": .flatFee
            case "per_unit": .perUnit
            case "tiered": .tiered
            case "volume": .volume
            case "stairstep": .stairstep
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flatFee: "flat_fee"
        case .perUnit: "per_unit"
        case .tiered: "tiered"
        case .volume: "volume"
        case .stairstep: "stairstep"
        case .other(let value): value
        }
    }
}

extension Chargebee.QuoteLineGroup.LineItems.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adhoc": .adhoc
            case "plan_item_price": .planItemPrice
            case "addon_item_price": .addonItemPrice
            case "charge_item_price": .chargeItemPrice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adhoc: "adhoc"
        case .planItemPrice: "plan_item_price"
        case .addonItemPrice: "addon_item_price"
        case .chargeItemPrice: "charge_item_price"
        case .other(let value): value
        }
    }
}

extension Chargebee.QuoteLineGroup.LineItems.TaxExemptReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tax_not_configured": .taxNotConfigured
            case "region_non_taxable": .regionNonTaxable
            case "export": .export
            case "customer_exempt": .customerExempt
            case "product_exempt": .productExempt
            case "zero_rated": .zeroRated
            case "reverse_charge": .reverseCharge
            case "high_value_physical_goods": .highValuePhysicalGoods
            case "zero_value_item": .zeroValueItem
            case "tax_not_configured_external_provider": .taxNotConfiguredExternalProvider
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .taxNotConfigured: "tax_not_configured"
        case .regionNonTaxable: "region_non_taxable"
        case .export: "export"
        case .customerExempt: "customer_exempt"
        case .productExempt: "product_exempt"
        case .zeroRated: "zero_rated"
        case .reverseCharge: "reverse_charge"
        case .highValuePhysicalGoods: "high_value_physical_goods"
        case .zeroValueItem: "zero_value_item"
        case .taxNotConfiguredExternalProvider: "tax_not_configured_external_provider"
        case .other(let value): value
        }
    }
}

extension Chargebee.QuoteLineGroup.LineItems.ProrationMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "reset": .reset
            case "delta": .delta
            case "service_period_revision": .servicePeriodRevision
            case "adjusted_term": .adjustedTerm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reset: "reset"
        case .delta: "delta"
        case .servicePeriodRevision: "service_period_revision"
        case .adjustedTerm: "adjusted_term"
        case .other(let value): value
        }
    }
}

extension Chargebee.QuoteLineGroup.LineItems {
    public enum PricingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flatFee
        case perUnit
        case tiered
        case volume
        case stairstep
        case other(String)
    }
}

extension Chargebee.QuoteLineGroup.LineItems {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adhoc
        case planItemPrice
        case addonItemPrice
        case chargeItemPrice
        case other(String)
    }
}

extension Chargebee.QuoteLineGroup.LineItems {
    public enum TaxExemptReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case taxNotConfigured
        case regionNonTaxable
        case export
        case customerExempt
        case productExempt
        case zeroRated
        case reverseCharge
        case highValuePhysicalGoods
        case zeroValueItem
        case taxNotConfiguredExternalProvider
        case other(String)
    }
}

extension Chargebee.QuoteLineGroup.LineItems {
    public enum ProrationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reset
        case delta
        case servicePeriodRevision
        case adjustedTerm
        case other(String)
    }
}

extension Chargebee.QuoteLineGroup.LineItemDiscounts.DiscountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "item_level_coupon": .itemLevelCoupon
            case "document_level_coupon": .documentLevelCoupon
            case "promotional_credits": .promotionalCredits
            case "prorated_credits": .proratedCredits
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
        case .promotionalCredits: "promotional_credits"
        case .proratedCredits: "prorated_credits"
        case .itemLevelDiscount: "item_level_discount"
        case .documentLevelDiscount: "document_level_discount"
        case .other(let value): value
        }
    }
}

extension Chargebee.QuoteLineGroup.LineItemDiscounts {
    public enum DiscountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case itemLevelCoupon
        case documentLevelCoupon
        case promotionalCredits
        case proratedCredits
        case itemLevelDiscount
        case documentLevelDiscount
        case other(String)
    }
}

extension Chargebee.QuoteLineGroup.LineItemTaxes.TaxJurisType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "country": .country
            case "federal": .federal
            case "state": .state
            case "county": .county
            case "city": .city
            case "special": .special
            case "unincorporated": .unincorporated
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .country: "country"
        case .federal: "federal"
        case .state: "state"
        case .county: "county"
        case .city: "city"
        case .special: "special"
        case .unincorporated: "unincorporated"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Chargebee.QuoteLineGroup.LineItemTaxes {
    public enum TaxJurisType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case country
        case federal
        case state
        case county
        case city
        case special
        case unincorporated
        case other
        case otherValue(String)
    }
}

extension Chargebee.QuoteLineGroup.Discounts.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "item_level_coupon": .itemLevelCoupon
            case "document_level_coupon": .documentLevelCoupon
            case "promotional_credits": .promotionalCredits
            case "prorated_credits": .proratedCredits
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
        case .promotionalCredits: "promotional_credits"
        case .proratedCredits: "prorated_credits"
        case .itemLevelDiscount: "item_level_discount"
        case .documentLevelDiscount: "document_level_discount"
        case .other(let value): value
        }
    }
}

extension Chargebee.QuoteLineGroup.Discounts.DiscountType {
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

extension Chargebee.QuoteLineGroup.Discounts {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case itemLevelCoupon
        case documentLevelCoupon
        case promotionalCredits
        case proratedCredits
        case itemLevelDiscount
        case documentLevelDiscount
        case other(String)
    }
}

extension Chargebee.QuoteLineGroup.Discounts {
    public enum DiscountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentage
        case other(String)
    }
}

extension Chargebee.QuoteLineGroup {
    public enum ChargeEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case subscriptionCreation
        case trialStart
        case subscriptionChange
        case subscriptionRenewal
        case subscriptionCancel
        case other(String)
    }
}

extension Chargebee.QuoteLineGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var dateFrom: Int64
        public var dateTo: Int64
        public var unitAmount: Int64
        public var isTaxed: Bool
        public var description: String
        public var entityType: Chargebee.QuoteLineGroup.LineItems.EntityType
        public var id: String?
        public var subscriptionId: String?
        public var quantity: Int32?
        public var amount: Int64?
        public var pricingModel: Chargebee.QuoteLineGroup.LineItems.PricingModel?
        public var taxAmount: Int64?
        public var taxRate: Double?
        public var unitAmountInDecimal: String?
        public var quantityInDecimal: String?
        public var amountInDecimal: String?
        public var discountAmount: Int64?
        public var itemLevelDiscountAmount: Int64?
        public var metered: Bool?
        public var isPercentagePricing: Bool?
        public var referenceLineItemId: String?
        public var entityDescription: String?
        public var taxExemptReason: Chargebee.QuoteLineGroup.LineItems.TaxExemptReason?
        public var entityId: String?
        public var customerId: String?
        public var prorationMode: Chargebee.QuoteLineGroup.LineItems.ProrationMode?

        public init(
            dateFrom: Int64,
            dateTo: Int64,
            unitAmount: Int64,
            isTaxed: Bool,
            description: String,
            entityType: Chargebee.QuoteLineGroup.LineItems.EntityType,
            id: String? = nil,
            subscriptionId: String? = nil,
            quantity: Int32? = nil,
            amount: Int64? = nil,
            pricingModel: Chargebee.QuoteLineGroup.LineItems.PricingModel? = nil,
            taxAmount: Int64? = nil,
            taxRate: Double? = nil,
            unitAmountInDecimal: String? = nil,
            quantityInDecimal: String? = nil,
            amountInDecimal: String? = nil,
            discountAmount: Int64? = nil,
            itemLevelDiscountAmount: Int64? = nil,
            metered: Bool? = nil,
            isPercentagePricing: Bool? = nil,
            referenceLineItemId: String? = nil,
            entityDescription: String? = nil,
            taxExemptReason: Chargebee.QuoteLineGroup.LineItems.TaxExemptReason? = nil,
            entityId: String? = nil,
            customerId: String? = nil,
            prorationMode: Chargebee.QuoteLineGroup.LineItems.ProrationMode? = nil
        ) {
            self.dateFrom = dateFrom
            self.dateTo = dateTo
            self.unitAmount = unitAmount
            self.isTaxed = isTaxed
            self.description = description
            self.entityType = entityType
            self.id = id
            self.subscriptionId = subscriptionId
            self.quantity = quantity
            self.amount = amount
            self.pricingModel = pricingModel
            self.taxAmount = taxAmount
            self.taxRate = taxRate
            self.unitAmountInDecimal = unitAmountInDecimal
            self.quantityInDecimal = quantityInDecimal
            self.amountInDecimal = amountInDecimal
            self.discountAmount = discountAmount
            self.itemLevelDiscountAmount = itemLevelDiscountAmount
            self.metered = metered
            self.isPercentagePricing = isPercentagePricing
            self.referenceLineItemId = referenceLineItemId
            self.entityDescription = entityDescription
            self.taxExemptReason = taxExemptReason
            self.entityId = entityId
            self.customerId = customerId
            self.prorationMode = prorationMode
        }
    }
}

extension Chargebee.QuoteLineGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemDiscounts: Hashable, Sendable, JSON.Coded {
        public var lineItemId: String
        public var discountType: Chargebee.QuoteLineGroup.LineItemDiscounts.DiscountType
        public var discountAmount: Int64
        public var couponId: String?
        public var entityId: String?

        public init(lineItemId: String, discountType: Chargebee.QuoteLineGroup.LineItemDiscounts.DiscountType, discountAmount: Int64, couponId: String? = nil, entityId: String? = nil) {
            self.lineItemId = lineItemId
            self.discountType = discountType
            self.discountAmount = discountAmount
            self.couponId = couponId
            self.entityId = entityId
        }
    }
}

extension Chargebee.QuoteLineGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemTaxes: Hashable, Sendable, JSON.Coded {
        public var taxName: String
        public var taxRate: Double
        public var taxableAmount: Int64
        public var taxAmount: Int64
        public var lineItemId: String?
        public var dateTo: Int64?
        public var dateFrom: Int64?
        public var proratedTaxableAmount: JSON.Decimal?
        public var isPartialTaxApplied: Bool?
        public var isNonComplianceTax: Bool?
        public var taxJurisType: Chargebee.QuoteLineGroup.LineItemTaxes.TaxJurisType?
        public var taxJurisName: String?
        public var taxJurisCode: String?
        public var taxAmountInLocalCurrency: Int64?
        public var localCurrencyCode: String?

        public init(
            taxName: String,
            taxRate: Double,
            taxableAmount: Int64,
            taxAmount: Int64,
            lineItemId: String? = nil,
            dateTo: Int64? = nil,
            dateFrom: Int64? = nil,
            proratedTaxableAmount: JSON.Decimal? = nil,
            isPartialTaxApplied: Bool? = nil,
            isNonComplianceTax: Bool? = nil,
            taxJurisType: Chargebee.QuoteLineGroup.LineItemTaxes.TaxJurisType? = nil,
            taxJurisName: String? = nil,
            taxJurisCode: String? = nil,
            taxAmountInLocalCurrency: Int64? = nil,
            localCurrencyCode: String? = nil
        ) {
            self.taxName = taxName
            self.taxRate = taxRate
            self.taxableAmount = taxableAmount
            self.taxAmount = taxAmount
            self.lineItemId = lineItemId
            self.dateTo = dateTo
            self.dateFrom = dateFrom
            self.proratedTaxableAmount = proratedTaxableAmount
            self.isPartialTaxApplied = isPartialTaxApplied
            self.isNonComplianceTax = isNonComplianceTax
            self.taxJurisType = taxJurisType
            self.taxJurisName = taxJurisName
            self.taxJurisCode = taxJurisCode
            self.taxAmountInLocalCurrency = taxAmountInLocalCurrency
            self.localCurrencyCode = localCurrencyCode
        }
    }
}

extension Chargebee.QuoteLineGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var entityType: Chargebee.QuoteLineGroup.Discounts.EntityType
        public var description: String?
        public var lineItemId: String?
        public var discountType: Chargebee.QuoteLineGroup.Discounts.DiscountType?
        public var entityId: String?
        public var couponSetCode: String?

        public init(
            amount: Int64,
            entityType: Chargebee.QuoteLineGroup.Discounts.EntityType,
            description: String? = nil,
            lineItemId: String? = nil,
            discountType: Chargebee.QuoteLineGroup.Discounts.DiscountType? = nil,
            entityId: String? = nil,
            couponSetCode: String? = nil
        ) {
            self.amount = amount
            self.entityType = entityType
            self.description = description
            self.lineItemId = lineItemId
            self.discountType = discountType
            self.entityId = entityId
            self.couponSetCode = couponSetCode
        }
    }
}

extension Chargebee.QuoteLineGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Taxes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var amount: Int64
        public var description: String?

        public init(name: String, amount: Int64, description: String? = nil) {
            self.name = name
            self.amount = amount
            self.description = description
        }
    }
}
