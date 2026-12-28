public import Chargebee_Types_1
public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Quote: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var customerId: String
        public var status: Chargebee.Quote.Status
        public var operationType: Chargebee.Quote.OperationType
        public var priceType: Chargebee.Quote.PriceType
        public var validTill: Int64
        public var date: Int64
        public var subTotal: Int64
        public var currencyCode: String
        public var deleted: Bool
        public var name: String?
        public var poNumber: String?
        public var subscriptionId: String?
        public var invoiceId: String?
        public var vatNumber: String?
        public var totalPayable: Int64?
        public var chargeOnAcceptance: Int64?
        public var total: Int64?
        public var creditsApplied: Int64?
        public var amountPaid: Int64?
        public var amountDue: Int64?
        public var version: Int32?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var vatNumberPrefix: String?
        public var taxCategory: String?
        public var notes: [JSON]?
        public var contractTermStart: Int64?
        public var contractTermEnd: Int64?
        public var contractTermTerminationFee: Int64?
        public var businessEntityId: String?
        public var totalContractValue: Int64?
        public var totalDiscount: Int64?
        public var hasEntitlements: Bool?
        public var lineItems: [Chargebee.Quote.LineItems]?
        public var lineItemTiers: [Chargebee.Quote.LineItemTiers]?
        public var lineItemDiscounts: [Chargebee.Quote.LineItemDiscounts]?
        public var lineItemTaxes: [Chargebee.Quote.LineItemTaxes]?
        public var discounts: [Chargebee.Quote.Discounts]?
        public var taxes: [Chargebee.Quote.Taxes]?
        public var shippingAddress: Chargebee.Quote.ShippingAddress?
        public var billingAddress: Chargebee.Quote.BillingAddress?
        @Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            id: String,
            customerId: String,
            status: Chargebee.Quote.Status,
            operationType: Chargebee.Quote.OperationType,
            priceType: Chargebee.Quote.PriceType,
            validTill: Int64,
            date: Int64,
            subTotal: Int64,
            currencyCode: String,
            deleted: Bool,
            name: String? = nil,
            poNumber: String? = nil,
            subscriptionId: String? = nil,
            invoiceId: String? = nil,
            vatNumber: String? = nil,
            totalPayable: Int64? = nil,
            chargeOnAcceptance: Int64? = nil,
            total: Int64? = nil,
            creditsApplied: Int64? = nil,
            amountPaid: Int64? = nil,
            amountDue: Int64? = nil,
            version: Int32? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            vatNumberPrefix: String? = nil,
            taxCategory: String? = nil,
            notes: [JSON]? = nil,
            contractTermStart: Int64? = nil,
            contractTermEnd: Int64? = nil,
            contractTermTerminationFee: Int64? = nil,
            businessEntityId: String? = nil,
            totalContractValue: Int64? = nil,
            totalDiscount: Int64? = nil,
            hasEntitlements: Bool? = nil,
            lineItems: [Chargebee.Quote.LineItems]? = nil,
            lineItemTiers: [Chargebee.Quote.LineItemTiers]? = nil,
            lineItemDiscounts: [Chargebee.Quote.LineItemDiscounts]? = nil,
            lineItemTaxes: [Chargebee.Quote.LineItemTaxes]? = nil,
            discounts: [Chargebee.Quote.Discounts]? = nil,
            taxes: [Chargebee.Quote.Taxes]? = nil,
            shippingAddress: Chargebee.Quote.ShippingAddress? = nil,
            billingAddress: Chargebee.Quote.BillingAddress? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.customerId = customerId
            self.status = status
            self.operationType = operationType
            self.priceType = priceType
            self.validTill = validTill
            self.date = date
            self.subTotal = subTotal
            self.currencyCode = currencyCode
            self.deleted = deleted
            self.name = name
            self.poNumber = poNumber
            self.subscriptionId = subscriptionId
            self.invoiceId = invoiceId
            self.vatNumber = vatNumber
            self.totalPayable = totalPayable
            self.chargeOnAcceptance = chargeOnAcceptance
            self.total = total
            self.creditsApplied = creditsApplied
            self.amountPaid = amountPaid
            self.amountDue = amountDue
            self.version = version
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.vatNumberPrefix = vatNumberPrefix
            self.taxCategory = taxCategory
            self.notes = notes
            self.contractTermStart = contractTermStart
            self.contractTermEnd = contractTermEnd
            self.contractTermTerminationFee = contractTermTerminationFee
            self.businessEntityId = businessEntityId
            self.totalContractValue = totalContractValue
            self.totalDiscount = totalDiscount
            self.hasEntitlements = hasEntitlements
            self.lineItems = lineItems
            self.lineItemTiers = lineItemTiers
            self.lineItemDiscounts = lineItemDiscounts
            self.lineItemTaxes = lineItemTaxes
            self.discounts = discounts
            self.taxes = taxes
            self.shippingAddress = shippingAddress
            self.billingAddress = billingAddress
            self.additional = additional
        }
    }
}

extension Chargebee.Quote.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "accepted": .accepted
            case "declined": .declined
            case "invoiced": .invoiced
            case "closed": .closed
            case "pending_approval": .pendingApproval
            case "approval_rejected": .approvalRejected
            case "proposed": .proposed
            case "voided": .voided
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .accepted: "accepted"
        case .declined: "declined"
        case .invoiced: "invoiced"
        case .closed: "closed"
        case .pendingApproval: "pending_approval"
        case .approvalRejected: "approval_rejected"
        case .proposed: "proposed"
        case .voided: "voided"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Chargebee.Quote.OperationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "create_subscription_for_customer": .createSubscriptionForCustomer
            case "change_subscription": .changeSubscription
            case "onetime_invoice": .onetimeInvoice
            case "renew_subscription": .renewSubscription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .createSubscriptionForCustomer: "create_subscription_for_customer"
        case .changeSubscription: "change_subscription"
        case .onetimeInvoice: "onetime_invoice"
        case .renewSubscription: "renew_subscription"
        case .other(let value): value
        }
    }
}

extension Chargebee.Quote.PriceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tax_exclusive": .taxExclusive
            case "tax_inclusive": .taxInclusive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .taxExclusive: "tax_exclusive"
        case .taxInclusive: "tax_inclusive"
        case .other(let value): value
        }
    }
}

extension Chargebee.Quote.LineItems.PricingModel {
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

extension Chargebee.Quote.LineItems.EntityType {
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

extension Chargebee.Quote.LineItems.TaxExemptReason {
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

extension Chargebee.Quote.LineItems.ProrationMode {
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

extension Chargebee.Quote.LineItems {
    public enum PricingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flatFee
        case perUnit
        case tiered
        case volume
        case stairstep
        case other(String)
    }
}

extension Chargebee.Quote.LineItems {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adhoc
        case planItemPrice
        case addonItemPrice
        case chargeItemPrice
        case other(String)
    }
}

extension Chargebee.Quote.LineItems {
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

extension Chargebee.Quote.LineItems {
    public enum ProrationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reset
        case delta
        case servicePeriodRevision
        case adjustedTerm
        case other(String)
    }
}

extension Chargebee.Quote.LineItemTiers.PricingType {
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

extension Chargebee.Quote.LineItemTiers {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perUnit
        case flatFee
        case package
        case other(String)
    }
}

extension Chargebee.Quote.LineItemDiscounts.DiscountType {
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

extension Chargebee.Quote.LineItemDiscounts {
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

extension Chargebee.Quote.LineItemTaxes.TaxJurisType {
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

extension Chargebee.Quote.LineItemTaxes {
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

extension Chargebee.Quote.Discounts.EntityType {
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

extension Chargebee.Quote.Discounts.DiscountType {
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

extension Chargebee.Quote.Discounts {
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

extension Chargebee.Quote.Discounts {
    public enum DiscountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentage
        case other(String)
    }
}

extension Chargebee.Quote.ShippingAddress.ValidationStatus {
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

extension Chargebee.Quote.ShippingAddress {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.Quote.BillingAddress.ValidationStatus {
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

extension Chargebee.Quote.BillingAddress {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.Quote {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case accepted
        case declined
        case invoiced
        case closed
        case pendingApproval
        case approvalRejected
        case proposed
        case voided
        case expired
        case other(String)
    }
}

extension Chargebee.Quote {
    public enum OperationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case createSubscriptionForCustomer
        case changeSubscription
        case onetimeInvoice
        case renewSubscription
        case other(String)
    }
}

extension Chargebee.Quote {
    public enum PriceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case taxExclusive
        case taxInclusive
        case other(String)
    }
}

extension Chargebee.Quote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var dateFrom: Int64
        public var dateTo: Int64
        public var unitAmount: Int64
        public var isTaxed: Bool
        public var description: String
        public var entityType: Chargebee.Quote.LineItems.EntityType
        public var id: String?
        public var subscriptionId: String?
        public var quantity: Int32?
        public var amount: Int64?
        public var pricingModel: Chargebee.Quote.LineItems.PricingModel?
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
        public var taxExemptReason: Chargebee.Quote.LineItems.TaxExemptReason?
        public var entityId: String?
        public var customerId: String?
        public var prorationMode: Chargebee.Quote.LineItems.ProrationMode?

        public init(
            dateFrom: Int64,
            dateTo: Int64,
            unitAmount: Int64,
            isTaxed: Bool,
            description: String,
            entityType: Chargebee.Quote.LineItems.EntityType,
            id: String? = nil,
            subscriptionId: String? = nil,
            quantity: Int32? = nil,
            amount: Int64? = nil,
            pricingModel: Chargebee.Quote.LineItems.PricingModel? = nil,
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
            taxExemptReason: Chargebee.Quote.LineItems.TaxExemptReason? = nil,
            entityId: String? = nil,
            customerId: String? = nil,
            prorationMode: Chargebee.Quote.LineItems.ProrationMode? = nil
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

extension Chargebee.Quote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemTiers: Hashable, Sendable, JSON.Coded {
        public var startingUnit: Int32
        public var quantityUsed: Int32
        public var unitAmount: Int64
        public var lineItemId: String?
        public var endingUnit: Int32?
        public var startingUnitInDecimal: String?
        public var endingUnitInDecimal: String?
        public var quantityUsedInDecimal: String?
        public var unitAmountInDecimal: String?
        public var pricingType: Chargebee.Quote.LineItemTiers.PricingType?
        public var packageSize: Int32?

        public init(
            startingUnit: Int32,
            quantityUsed: Int32,
            unitAmount: Int64,
            lineItemId: String? = nil,
            endingUnit: Int32? = nil,
            startingUnitInDecimal: String? = nil,
            endingUnitInDecimal: String? = nil,
            quantityUsedInDecimal: String? = nil,
            unitAmountInDecimal: String? = nil,
            pricingType: Chargebee.Quote.LineItemTiers.PricingType? = nil,
            packageSize: Int32? = nil
        ) {
            self.startingUnit = startingUnit
            self.quantityUsed = quantityUsed
            self.unitAmount = unitAmount
            self.lineItemId = lineItemId
            self.endingUnit = endingUnit
            self.startingUnitInDecimal = startingUnitInDecimal
            self.endingUnitInDecimal = endingUnitInDecimal
            self.quantityUsedInDecimal = quantityUsedInDecimal
            self.unitAmountInDecimal = unitAmountInDecimal
            self.pricingType = pricingType
            self.packageSize = packageSize
        }
    }
}

extension Chargebee.Quote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemDiscounts: Hashable, Sendable, JSON.Coded {
        public var lineItemId: String
        public var discountType: Chargebee.Quote.LineItemDiscounts.DiscountType
        public var discountAmount: Int64
        public var couponId: String?
        public var entityId: String?

        public init(lineItemId: String, discountType: Chargebee.Quote.LineItemDiscounts.DiscountType, discountAmount: Int64, couponId: String? = nil, entityId: String? = nil) {
            self.lineItemId = lineItemId
            self.discountType = discountType
            self.discountAmount = discountAmount
            self.couponId = couponId
            self.entityId = entityId
        }
    }
}

extension Chargebee.Quote {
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
        public var taxJurisType: Chargebee.Quote.LineItemTaxes.TaxJurisType?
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
            taxJurisType: Chargebee.Quote.LineItemTaxes.TaxJurisType? = nil,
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

extension Chargebee.Quote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var entityType: Chargebee.Quote.Discounts.EntityType
        public var description: String?
        public var lineItemId: String?
        public var discountType: Chargebee.Quote.Discounts.DiscountType?
        public var entityId: String?
        public var couponSetCode: String?

        public init(
            amount: Int64,
            entityType: Chargebee.Quote.Discounts.EntityType,
            description: String? = nil,
            lineItemId: String? = nil,
            discountType: Chargebee.Quote.Discounts.DiscountType? = nil,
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

extension Chargebee.Quote {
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

extension Chargebee.Quote {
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
        public var validationStatus: Chargebee.Quote.ShippingAddress.ValidationStatus?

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
            validationStatus: Chargebee.Quote.ShippingAddress.ValidationStatus? = nil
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

extension Chargebee.Quote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingAddress: Hashable, Sendable, JSON.Coded {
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
        public var validationStatus: Chargebee.Quote.BillingAddress.ValidationStatus?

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
            validationStatus: Chargebee.Quote.BillingAddress.ValidationStatus? = nil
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
