public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditNote: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var customerId: String
        public var type: Chargebee.CreditNote.TypeValue
        public var status: Chargebee.CreditNote.Status
        public var priceType: Chargebee.CreditNote.PriceType
        public var currencyCode: String
        public var subTotal: Int64
        public var deleted: Bool
        public var brandId: String?
        public var subscriptionId: String?
        public var referenceInvoiceId: String?
        public var reasonCode: Chargebee.CreditNote.ReasonCode?
        public var vatNumber: String?
        public var date: Int64?
        public var total: Int64?
        public var amountAllocated: Int64?
        public var amountRefunded: Int64?
        public var amountAvailable: Int64?
        public var refundedAt: Int64?
        public var voidedAt: Int64?
        public var generatedAt: Int64?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var channel: Chargebee.CreditNote.Channel?
        public var lineItemsNextOffset: String?
        public var subTotalInLocalCurrency: Int64?
        public var totalInLocalCurrency: Int64?
        public var localCurrencyCode: String?
        public var roundOffAmount: Int64?
        public var fractionalCorrection: Int64?
        public var notes: [String]?
        public var taxCategory: String?
        public var localCurrencyExchangeRate: JSON.Decimal?
        public var createReasonCode: String?
        public var vatNumberPrefix: String?
        public var businessEntityId: String?
        public var lineItems: [Chargebee.CreditNote.LineItems]?
        public var lineItemTiers: [Chargebee.CreditNote.LineItemTiers]?
        public var lineItemDiscounts: [Chargebee.CreditNote.LineItemDiscounts]?
        public var lineItemTaxes: [Chargebee.CreditNote.LineItemTaxes]?
        public var lineItemAddresses: [Chargebee.CreditNote.LineItemAddresses]?
        public var discounts: [Chargebee.CreditNote.Discounts]?
        public var taxes: [Chargebee.CreditNote.Taxes]?
        public var taxOrigin: Chargebee.CreditNote.TaxOrigin?
        public var linkedRefunds: [Chargebee.CreditNote.LinkedRefunds]?
        public var linkedTaxWithheldRefunds: [Chargebee.CreditNote.LinkedTaxWithheldRefunds]?
        public var allocations: [Chargebee.CreditNote.Allocations]?
        public var exchangeRates: [Chargebee.CreditNote.ExchangeRates]?
        public var shippingAddress: Chargebee.CreditNote.ShippingAddress?
        public var billingAddress: Chargebee.CreditNote.BillingAddress?
        public var einvoice: Chargebee.CreditNote.Einvoice?
        public var siteDetailsAtCreation: Chargebee.CreditNote.SiteDetailsAtCreation?
        @Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            id: String,
            customerId: String,
            type: Chargebee.CreditNote.TypeValue,
            status: Chargebee.CreditNote.Status,
            priceType: Chargebee.CreditNote.PriceType,
            currencyCode: String,
            subTotal: Int64,
            deleted: Bool,
            brandId: String? = nil,
            subscriptionId: String? = nil,
            referenceInvoiceId: String? = nil,
            reasonCode: Chargebee.CreditNote.ReasonCode? = nil,
            vatNumber: String? = nil,
            date: Int64? = nil,
            total: Int64? = nil,
            amountAllocated: Int64? = nil,
            amountRefunded: Int64? = nil,
            amountAvailable: Int64? = nil,
            refundedAt: Int64? = nil,
            voidedAt: Int64? = nil,
            generatedAt: Int64? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            channel: Chargebee.CreditNote.Channel? = nil,
            lineItemsNextOffset: String? = nil,
            subTotalInLocalCurrency: Int64? = nil,
            totalInLocalCurrency: Int64? = nil,
            localCurrencyCode: String? = nil,
            roundOffAmount: Int64? = nil,
            fractionalCorrection: Int64? = nil,
            notes: [String]? = nil,
            taxCategory: String? = nil,
            localCurrencyExchangeRate: JSON.Decimal? = nil,
            createReasonCode: String? = nil,
            vatNumberPrefix: String? = nil,
            businessEntityId: String? = nil,
            lineItems: [Chargebee.CreditNote.LineItems]? = nil,
            lineItemTiers: [Chargebee.CreditNote.LineItemTiers]? = nil,
            lineItemDiscounts: [Chargebee.CreditNote.LineItemDiscounts]? = nil,
            lineItemTaxes: [Chargebee.CreditNote.LineItemTaxes]? = nil,
            lineItemAddresses: [Chargebee.CreditNote.LineItemAddresses]? = nil,
            discounts: [Chargebee.CreditNote.Discounts]? = nil,
            taxes: [Chargebee.CreditNote.Taxes]? = nil,
            taxOrigin: Chargebee.CreditNote.TaxOrigin? = nil,
            linkedRefunds: [Chargebee.CreditNote.LinkedRefunds]? = nil,
            linkedTaxWithheldRefunds: [Chargebee.CreditNote.LinkedTaxWithheldRefunds]? = nil,
            allocations: [Chargebee.CreditNote.Allocations]? = nil,
            exchangeRates: [Chargebee.CreditNote.ExchangeRates]? = nil,
            shippingAddress: Chargebee.CreditNote.ShippingAddress? = nil,
            billingAddress: Chargebee.CreditNote.BillingAddress? = nil,
            einvoice: Chargebee.CreditNote.Einvoice? = nil,
            siteDetailsAtCreation: Chargebee.CreditNote.SiteDetailsAtCreation? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.customerId = customerId
            self.type = type
            self.status = status
            self.priceType = priceType
            self.currencyCode = currencyCode
            self.subTotal = subTotal
            self.deleted = deleted
            self.brandId = brandId
            self.subscriptionId = subscriptionId
            self.referenceInvoiceId = referenceInvoiceId
            self.reasonCode = reasonCode
            self.vatNumber = vatNumber
            self.date = date
            self.total = total
            self.amountAllocated = amountAllocated
            self.amountRefunded = amountRefunded
            self.amountAvailable = amountAvailable
            self.refundedAt = refundedAt
            self.voidedAt = voidedAt
            self.generatedAt = generatedAt
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.channel = channel
            self.lineItemsNextOffset = lineItemsNextOffset
            self.subTotalInLocalCurrency = subTotalInLocalCurrency
            self.totalInLocalCurrency = totalInLocalCurrency
            self.localCurrencyCode = localCurrencyCode
            self.roundOffAmount = roundOffAmount
            self.fractionalCorrection = fractionalCorrection
            self.notes = notes
            self.taxCategory = taxCategory
            self.localCurrencyExchangeRate = localCurrencyExchangeRate
            self.createReasonCode = createReasonCode
            self.vatNumberPrefix = vatNumberPrefix
            self.businessEntityId = businessEntityId
            self.lineItems = lineItems
            self.lineItemTiers = lineItemTiers
            self.lineItemDiscounts = lineItemDiscounts
            self.lineItemTaxes = lineItemTaxes
            self.lineItemAddresses = lineItemAddresses
            self.discounts = discounts
            self.taxes = taxes
            self.taxOrigin = taxOrigin
            self.linkedRefunds = linkedRefunds
            self.linkedTaxWithheldRefunds = linkedTaxWithheldRefunds
            self.allocations = allocations
            self.exchangeRates = exchangeRates
            self.shippingAddress = shippingAddress
            self.billingAddress = billingAddress
            self.einvoice = einvoice
            self.siteDetailsAtCreation = siteDetailsAtCreation
            self.additional = additional
        }
    }
}

extension Chargebee.CreditNote.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adjustment": .adjustment
            case "refundable": .refundable
            case "store": .store
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adjustment: "adjustment"
        case .refundable: "refundable"
        case .store: "store"
        case .other(let value): value
        }
    }
}

extension Chargebee.CreditNote.ReasonCode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "write_off": .writeOff
            case "subscription_change": .subscriptionChange
            case "subscription_cancellation": .subscriptionCancellation
            case "subscription_pause": .subscriptionPause
            case "chargeback": .chargeback
            case "product_unsatisfactory": .productUnsatisfactory
            case "service_unsatisfactory": .serviceUnsatisfactory
            case "order_change": .orderChange
            case "order_cancellation": .orderCancellation
            case "waiver": .waiver
            case "other": .other
            case "fraudulent": .fraudulent
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .writeOff: "write_off"
        case .subscriptionChange: "subscription_change"
        case .subscriptionCancellation: "subscription_cancellation"
        case .subscriptionPause: "subscription_pause"
        case .chargeback: "chargeback"
        case .productUnsatisfactory: "product_unsatisfactory"
        case .serviceUnsatisfactory: "service_unsatisfactory"
        case .orderChange: "order_change"
        case .orderCancellation: "order_cancellation"
        case .waiver: "waiver"
        case .other: "other"
        case .fraudulent: "fraudulent"
        case .otherValue(let value): value
        }
    }
}

extension Chargebee.CreditNote.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "adjusted": .adjusted
            case "refunded": .refunded
            case "refund_due": .refundDue
            case "voided": .voided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .adjusted: "adjusted"
        case .refunded: "refunded"
        case .refundDue: "refund_due"
        case .voided: "voided"
        case .other(let value): value
        }
    }
}

extension Chargebee.CreditNote.PriceType {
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

extension Chargebee.CreditNote.Channel {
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

extension Chargebee.CreditNote.LineItems.PricingModel {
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

extension Chargebee.CreditNote.LineItems.EntityType {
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

extension Chargebee.CreditNote.LineItems.TaxExemptReason {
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

extension Chargebee.CreditNote.LineItems.ProrationMode {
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

extension Chargebee.CreditNote.LineItems {
    public enum PricingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flatFee
        case perUnit
        case tiered
        case volume
        case stairstep
        case other(String)
    }
}

extension Chargebee.CreditNote.LineItems {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adhoc
        case planItemPrice
        case addonItemPrice
        case chargeItemPrice
        case other(String)
    }
}

extension Chargebee.CreditNote.LineItems {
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

extension Chargebee.CreditNote.LineItems {
    public enum ProrationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reset
        case delta
        case servicePeriodRevision
        case adjustedTerm
        case other(String)
    }
}

extension Chargebee.CreditNote.LineItemTiers.PricingType {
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

extension Chargebee.CreditNote.LineItemTiers {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perUnit
        case flatFee
        case package
        case other(String)
    }
}

extension Chargebee.CreditNote.LineItemDiscounts.DiscountType {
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

extension Chargebee.CreditNote.LineItemDiscounts {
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

extension Chargebee.CreditNote.LineItemTaxes.TaxJurisType {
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

extension Chargebee.CreditNote.LineItemTaxes {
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

extension Chargebee.CreditNote.LineItemAddresses.ValidationStatus {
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

extension Chargebee.CreditNote.LineItemAddresses {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.CreditNote.Discounts.EntityType {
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

extension Chargebee.CreditNote.Discounts.DiscountType {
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

extension Chargebee.CreditNote.Discounts {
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

extension Chargebee.CreditNote.Discounts {
    public enum DiscountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentage
        case other(String)
    }
}

extension Chargebee.CreditNote.LinkedRefunds.TxnStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "success": .success
            case "voided": .voided
            case "failure": .failure
            case "timeout": .timeout
            case "needs_attention": .needsAttention
            case "late_failure": .lateFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .success: "success"
        case .voided: "voided"
        case .failure: "failure"
        case .timeout: "timeout"
        case .needsAttention: "needs_attention"
        case .lateFailure: "late_failure"
        case .other(let value): value
        }
    }
}

extension Chargebee.CreditNote.LinkedRefunds {
    public enum TxnStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case success
        case voided
        case failure
        case timeout
        case needsAttention
        case lateFailure
        case other(String)
    }
}

extension Chargebee.CreditNote.Allocations.InvoiceStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "paid": .paid
            case "posted": .posted
            case "payment_due": .paymentDue
            case "not_paid": .notPaid
            case "voided": .voided
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .paid: "paid"
        case .posted: "posted"
        case .paymentDue: "payment_due"
        case .notPaid: "not_paid"
        case .voided: "voided"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Chargebee.CreditNote.Allocations.TaxApplication {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pre_tax": .preTax
            case "post_tax": .postTax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preTax: "pre_tax"
        case .postTax: "post_tax"
        case .other(let value): value
        }
    }
}

extension Chargebee.CreditNote.Allocations {
    public enum InvoiceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paid
        case posted
        case paymentDue
        case notPaid
        case voided
        case pending
        case other(String)
    }
}

extension Chargebee.CreditNote.Allocations {
    public enum TaxApplication: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preTax
        case postTax
        case other(String)
    }
}

extension Chargebee.CreditNote.ShippingAddress.ValidationStatus {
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

extension Chargebee.CreditNote.ShippingAddress {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.CreditNote.BillingAddress.ValidationStatus {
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

extension Chargebee.CreditNote.BillingAddress {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.CreditNote.Einvoice.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scheduled": .scheduled
            case "skipped": .skipped
            case "in_progress": .inProgress
            case "success": .success
            case "failed": .failed
            case "registered": .registered
            case "accepted": .accepted
            case "rejected": .rejected
            case "message_acknowledgement": .messageAcknowledgement
            case "in_process": .inProcess
            case "under_query": .underQuery
            case "conditionally_accepted": .conditionallyAccepted
            case "paid": .paid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "scheduled"
        case .skipped: "skipped"
        case .inProgress: "in_progress"
        case .success: "success"
        case .failed: "failed"
        case .registered: "registered"
        case .accepted: "accepted"
        case .rejected: "rejected"
        case .messageAcknowledgement: "message_acknowledgement"
        case .inProcess: "in_process"
        case .underQuery: "under_query"
        case .conditionallyAccepted: "conditionally_accepted"
        case .paid: "paid"
        case .other(let value): value
        }
    }
}

extension Chargebee.CreditNote.Einvoice {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case skipped
        case inProgress
        case success
        case failed
        case registered
        case accepted
        case rejected
        case messageAcknowledgement
        case inProcess
        case underQuery
        case conditionallyAccepted
        case paid
        case other(String)
    }
}

extension Chargebee.CreditNote {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjustment
        case refundable
        case store
        case other(String)
    }
}

extension Chargebee.CreditNote {
    public enum ReasonCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case writeOff
        case subscriptionChange
        case subscriptionCancellation
        case subscriptionPause
        case chargeback
        case productUnsatisfactory
        case serviceUnsatisfactory
        case orderChange
        case orderCancellation
        case waiver
        case other
        case fraudulent
        case otherValue(String)
    }
}

extension Chargebee.CreditNote {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjusted
        case refunded
        case refundDue
        case voided
        case other(String)
    }
}

extension Chargebee.CreditNote {
    public enum PriceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case taxExclusive
        case taxInclusive
        case other(String)
    }
}

extension Chargebee.CreditNote {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case web
        case appStore
        case playStore
        case other(String)
    }
}

extension Chargebee.CreditNote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var dateFrom: Int64
        public var dateTo: Int64
        public var unitAmount: Int64
        public var isTaxed: Bool
        public var description: String
        public var entityType: Chargebee.CreditNote.LineItems.EntityType
        public var id: String?
        public var subscriptionId: String?
        public var quantity: Int32?
        public var amount: Int64?
        public var pricingModel: Chargebee.CreditNote.LineItems.PricingModel?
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
        public var taxExemptReason: Chargebee.CreditNote.LineItems.TaxExemptReason?
        public var entityId: String?
        public var customerId: String?
        public var prorationMode: Chargebee.CreditNote.LineItems.ProrationMode?

        public init(
            dateFrom: Int64,
            dateTo: Int64,
            unitAmount: Int64,
            isTaxed: Bool,
            description: String,
            entityType: Chargebee.CreditNote.LineItems.EntityType,
            id: String? = nil,
            subscriptionId: String? = nil,
            quantity: Int32? = nil,
            amount: Int64? = nil,
            pricingModel: Chargebee.CreditNote.LineItems.PricingModel? = nil,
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
            taxExemptReason: Chargebee.CreditNote.LineItems.TaxExemptReason? = nil,
            entityId: String? = nil,
            customerId: String? = nil,
            prorationMode: Chargebee.CreditNote.LineItems.ProrationMode? = nil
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

extension Chargebee.CreditNote {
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
        public var pricingType: Chargebee.CreditNote.LineItemTiers.PricingType?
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
            pricingType: Chargebee.CreditNote.LineItemTiers.PricingType? = nil,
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

extension Chargebee.CreditNote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemDiscounts: Hashable, Sendable, JSON.Coded {
        public var lineItemId: String
        public var discountType: Chargebee.CreditNote.LineItemDiscounts.DiscountType
        public var discountAmount: Int64
        public var couponId: String?
        public var entityId: String?

        public init(lineItemId: String, discountType: Chargebee.CreditNote.LineItemDiscounts.DiscountType, discountAmount: Int64, couponId: String? = nil, entityId: String? = nil) {
            self.lineItemId = lineItemId
            self.discountType = discountType
            self.discountAmount = discountAmount
            self.couponId = couponId
            self.entityId = entityId
        }
    }
}

extension Chargebee.CreditNote {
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
        public var taxJurisType: Chargebee.CreditNote.LineItemTaxes.TaxJurisType?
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
            taxJurisType: Chargebee.CreditNote.LineItemTaxes.TaxJurisType? = nil,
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

extension Chargebee.CreditNote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemAddresses: Hashable, Sendable, JSON.Coded {
        public var lineItemId: String?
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
        public var validationStatus: Chargebee.CreditNote.LineItemAddresses.ValidationStatus?

        public init(
            lineItemId: String? = nil,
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
            validationStatus: Chargebee.CreditNote.LineItemAddresses.ValidationStatus? = nil
        ) {
            self.lineItemId = lineItemId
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

extension Chargebee.CreditNote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var entityType: Chargebee.CreditNote.Discounts.EntityType
        public var description: String?
        public var lineItemId: String?
        public var discountType: Chargebee.CreditNote.Discounts.DiscountType?
        public var entityId: String?
        public var couponSetCode: String?

        public init(
            amount: Int64,
            entityType: Chargebee.CreditNote.Discounts.EntityType,
            description: String? = nil,
            lineItemId: String? = nil,
            discountType: Chargebee.CreditNote.Discounts.DiscountType? = nil,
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

extension Chargebee.CreditNote {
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

extension Chargebee.CreditNote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxOrigin: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var registrationNumber: String?

        public init(country: String? = nil, registrationNumber: String? = nil) {
            self.country = country
            self.registrationNumber = registrationNumber
        }
    }
}

extension Chargebee.CreditNote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedRefunds: Hashable, Sendable, JSON.Coded {
        public var txnId: String
        public var appliedAmount: Int64
        public var appliedAt: Int64
        public var txnStatus: Chargebee.CreditNote.LinkedRefunds.TxnStatus?
        public var txnDate: Int64?
        public var txnAmount: Int64?
        public var refundReasonCode: String?

        public init(
            txnId: String,
            appliedAmount: Int64,
            appliedAt: Int64,
            txnStatus: Chargebee.CreditNote.LinkedRefunds.TxnStatus? = nil,
            txnDate: Int64? = nil,
            txnAmount: Int64? = nil,
            refundReasonCode: String? = nil
        ) {
            self.txnId = txnId
            self.appliedAmount = appliedAmount
            self.appliedAt = appliedAt
            self.txnStatus = txnStatus
            self.txnDate = txnDate
            self.txnAmount = txnAmount
            self.refundReasonCode = refundReasonCode
        }
    }
}

extension Chargebee.CreditNote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedTaxWithheldRefunds: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var amount: Int64?
        public var description: String?
        public var date: Int64?
        public var referenceNumber: String?

        public init(id: String, amount: Int64? = nil, description: String? = nil, date: Int64? = nil, referenceNumber: String? = nil) {
            self.id = id
            self.amount = amount
            self.description = description
            self.date = date
            self.referenceNumber = referenceNumber
        }
    }
}

extension Chargebee.CreditNote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Allocations: Hashable, Sendable, JSON.Coded {
        public var invoiceId: String
        public var allocatedAmount: Int64
        public var allocatedAt: Int64
        public var invoiceStatus: Chargebee.CreditNote.Allocations.InvoiceStatus
        public var invoiceDate: Int64?
        public var taxApplication: Chargebee.CreditNote.Allocations.TaxApplication?

        public init(
            invoiceId: String,
            allocatedAmount: Int64,
            allocatedAt: Int64,
            invoiceStatus: Chargebee.CreditNote.Allocations.InvoiceStatus,
            invoiceDate: Int64? = nil,
            taxApplication: Chargebee.CreditNote.Allocations.TaxApplication? = nil
        ) {
            self.invoiceId = invoiceId
            self.allocatedAmount = allocatedAmount
            self.allocatedAt = allocatedAt
            self.invoiceStatus = invoiceStatus
            self.invoiceDate = invoiceDate
            self.taxApplication = taxApplication
        }
    }
}

extension Chargebee.CreditNote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExchangeRates: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String
        public var rate: JSON.Decimal

        public init(currencyCode: String, rate: JSON.Decimal) {
            self.currencyCode = currencyCode
            self.rate = rate
        }
    }
}

extension Chargebee.CreditNote {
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
        public var validationStatus: Chargebee.CreditNote.ShippingAddress.ValidationStatus?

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
            validationStatus: Chargebee.CreditNote.ShippingAddress.ValidationStatus? = nil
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

extension Chargebee.CreditNote {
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
        public var validationStatus: Chargebee.CreditNote.BillingAddress.ValidationStatus?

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
            validationStatus: Chargebee.CreditNote.BillingAddress.ValidationStatus? = nil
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

extension Chargebee.CreditNote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Einvoice: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Chargebee.CreditNote.Einvoice.Status
        public var referenceId: String?
        public var referenceNumber: String?
        public var message: String?
        public var providerReferences: [JSON]?

        public init(id: String, status: Chargebee.CreditNote.Einvoice.Status, referenceId: String? = nil, referenceNumber: String? = nil, message: String? = nil, providerReferences: [JSON]? = nil) {
            self.id = id
            self.status = status
            self.referenceId = referenceId
            self.referenceNumber = referenceNumber
            self.message = message
            self.providerReferences = providerReferences
        }
    }
}

extension Chargebee.CreditNote {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SiteDetailsAtCreation: Hashable, Sendable, JSON.Coded {
        public var timezone: String?
        public var organizationAddress: JSON?

        public init(timezone: String? = nil, organizationAddress: JSON? = nil) {
            self.timezone = timezone
            self.organizationAddress = organizationAddress
        }
    }
}
