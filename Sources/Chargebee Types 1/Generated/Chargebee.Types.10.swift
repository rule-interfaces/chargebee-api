public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invoice: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var customerId: String
        public var recurring: Bool
        public var status: Chargebee.Invoice.Status
        public var priceType: Chargebee.Invoice.PriceType
        public var currencyCode: String
        public var tax: Int64
        public var subTotal: Int64
        public var termFinalized: Bool
        public var isGifted: Bool
        public var deleted: Bool
        public var brandId: String?
        public var paymentOwner: String?
        public var subscriptionId: String?
        public var date: Int64?
        public var dueDate: Int64?
        public var netTermDays: Int32?
        public var poNumber: String?
        public var vatNumber: String?
        public var exchangeRate: JSON.Decimal?
        public var localCurrencyExchangeRate: JSON.Decimal?
        public var localCurrencyCode: String?
        public var subTotalInLocalCurrency: Int64?
        public var total: Int64?
        public var totalInLocalCurrency: Int64?
        public var amountDue: Int64?
        public var amountAdjusted: Int64?
        public var amountPaid: Int64?
        public var paidAt: Int64?
        public var writeOffAmount: Int64?
        public var creditsApplied: Int64?
        public var dunningStatus: Chargebee.Invoice.DunningStatus?
        public var nextRetryAt: Int64?
        public var voidedAt: Int64?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var lineItemsNextOffset: String?
        public var firstInvoice: Bool?
        public var newSalesAmount: Int64?
        public var hasAdvanceCharges: Bool?
        public var offlinePaymentMethod: Chargebee.Invoice.OfflinePaymentMethod?
        public var generatedAt: Int64?
        public var expectedPaymentDate: Int64?
        public var amountToCollect: Int64?
        public var roundOffAmount: Int64?
        public var voidReasonCode: String?
        public var taxCategory: String?
        public var vatNumberPrefix: String?
        public var channel: Chargebee.Invoice.Channel?
        public var businessEntityId: String?
        public var exchangeRates: [Chargebee.Invoice.ExchangeRates]?
        public var lineItems: [Chargebee.Invoice.LineItems]?
        public var lineItemTiers: [Chargebee.Invoice.LineItemTiers]?
        public var lineItemDiscounts: [Chargebee.Invoice.LineItemDiscounts]?
        public var lineItemTaxes: [Chargebee.Invoice.LineItemTaxes]?
        public var lineItemCredits: [Chargebee.Invoice.LineItemCredits]?
        public var lineItemAddresses: [Chargebee.Invoice.LineItemAddresses]?
        public var discounts: [Chargebee.Invoice.Discounts]?
        public var taxes: [Chargebee.Invoice.Taxes]?
        public var taxOrigin: Chargebee.Invoice.TaxOrigin?
        public var linkedTaxesWithheld: [Chargebee.Invoice.LinkedTaxesWithheld]?
        public var linkedPayments: [Chargebee.Invoice.LinkedPayments]?
        public var referenceTransactions: [Chargebee.Invoice.ReferenceTransactions]?
        public var dunningAttempts: [Chargebee.Invoice.DunningAttempts]?
        public var appliedCredits: [Chargebee.Invoice.AppliedCredits]?
        public var adjustmentCreditNotes: [Chargebee.Invoice.AdjustmentCreditNotes]?
        public var issuedCreditNotes: [Chargebee.Invoice.IssuedCreditNotes]?
        public var linkedOrders: [Chargebee.Invoice.LinkedOrders]?
        public var notes: [Chargebee.Invoice.Notes]?
        public var shippingAddress: Chargebee.Invoice.ShippingAddress?
        public var billingAddress: Chargebee.Invoice.BillingAddress?
        public var statementDescriptor: Chargebee.Invoice.StatementDescriptor?
        public var einvoice: Chargebee.Invoice.Einvoice?
        public var siteDetailsAtCreation: Chargebee.Invoice.SiteDetailsAtCreation?
        @Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            id: String,
            customerId: String,
            recurring: Bool,
            status: Chargebee.Invoice.Status,
            priceType: Chargebee.Invoice.PriceType,
            currencyCode: String,
            tax: Int64,
            subTotal: Int64,
            termFinalized: Bool,
            isGifted: Bool,
            deleted: Bool,
            brandId: String? = nil,
            paymentOwner: String? = nil,
            subscriptionId: String? = nil,
            date: Int64? = nil,
            dueDate: Int64? = nil,
            netTermDays: Int32? = nil,
            poNumber: String? = nil,
            vatNumber: String? = nil,
            exchangeRate: JSON.Decimal? = nil,
            localCurrencyExchangeRate: JSON.Decimal? = nil,
            localCurrencyCode: String? = nil,
            subTotalInLocalCurrency: Int64? = nil,
            total: Int64? = nil,
            totalInLocalCurrency: Int64? = nil,
            amountDue: Int64? = nil,
            amountAdjusted: Int64? = nil,
            amountPaid: Int64? = nil,
            paidAt: Int64? = nil,
            writeOffAmount: Int64? = nil,
            creditsApplied: Int64? = nil,
            dunningStatus: Chargebee.Invoice.DunningStatus? = nil,
            nextRetryAt: Int64? = nil,
            voidedAt: Int64? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            lineItemsNextOffset: String? = nil,
            firstInvoice: Bool? = nil,
            newSalesAmount: Int64? = nil,
            hasAdvanceCharges: Bool? = nil,
            offlinePaymentMethod: Chargebee.Invoice.OfflinePaymentMethod? = nil,
            generatedAt: Int64? = nil,
            expectedPaymentDate: Int64? = nil,
            amountToCollect: Int64? = nil,
            roundOffAmount: Int64? = nil,
            voidReasonCode: String? = nil,
            taxCategory: String? = nil,
            vatNumberPrefix: String? = nil,
            channel: Chargebee.Invoice.Channel? = nil,
            businessEntityId: String? = nil,
            exchangeRates: [Chargebee.Invoice.ExchangeRates]? = nil,
            lineItems: [Chargebee.Invoice.LineItems]? = nil,
            lineItemTiers: [Chargebee.Invoice.LineItemTiers]? = nil,
            lineItemDiscounts: [Chargebee.Invoice.LineItemDiscounts]? = nil,
            lineItemTaxes: [Chargebee.Invoice.LineItemTaxes]? = nil,
            lineItemCredits: [Chargebee.Invoice.LineItemCredits]? = nil,
            lineItemAddresses: [Chargebee.Invoice.LineItemAddresses]? = nil,
            discounts: [Chargebee.Invoice.Discounts]? = nil,
            taxes: [Chargebee.Invoice.Taxes]? = nil,
            taxOrigin: Chargebee.Invoice.TaxOrigin? = nil,
            linkedTaxesWithheld: [Chargebee.Invoice.LinkedTaxesWithheld]? = nil,
            linkedPayments: [Chargebee.Invoice.LinkedPayments]? = nil,
            referenceTransactions: [Chargebee.Invoice.ReferenceTransactions]? = nil,
            dunningAttempts: [Chargebee.Invoice.DunningAttempts]? = nil,
            appliedCredits: [Chargebee.Invoice.AppliedCredits]? = nil,
            adjustmentCreditNotes: [Chargebee.Invoice.AdjustmentCreditNotes]? = nil,
            issuedCreditNotes: [Chargebee.Invoice.IssuedCreditNotes]? = nil,
            linkedOrders: [Chargebee.Invoice.LinkedOrders]? = nil,
            notes: [Chargebee.Invoice.Notes]? = nil,
            shippingAddress: Chargebee.Invoice.ShippingAddress? = nil,
            billingAddress: Chargebee.Invoice.BillingAddress? = nil,
            statementDescriptor: Chargebee.Invoice.StatementDescriptor? = nil,
            einvoice: Chargebee.Invoice.Einvoice? = nil,
            siteDetailsAtCreation: Chargebee.Invoice.SiteDetailsAtCreation? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.customerId = customerId
            self.recurring = recurring
            self.status = status
            self.priceType = priceType
            self.currencyCode = currencyCode
            self.tax = tax
            self.subTotal = subTotal
            self.termFinalized = termFinalized
            self.isGifted = isGifted
            self.deleted = deleted
            self.brandId = brandId
            self.paymentOwner = paymentOwner
            self.subscriptionId = subscriptionId
            self.date = date
            self.dueDate = dueDate
            self.netTermDays = netTermDays
            self.poNumber = poNumber
            self.vatNumber = vatNumber
            self.exchangeRate = exchangeRate
            self.localCurrencyExchangeRate = localCurrencyExchangeRate
            self.localCurrencyCode = localCurrencyCode
            self.subTotalInLocalCurrency = subTotalInLocalCurrency
            self.total = total
            self.totalInLocalCurrency = totalInLocalCurrency
            self.amountDue = amountDue
            self.amountAdjusted = amountAdjusted
            self.amountPaid = amountPaid
            self.paidAt = paidAt
            self.writeOffAmount = writeOffAmount
            self.creditsApplied = creditsApplied
            self.dunningStatus = dunningStatus
            self.nextRetryAt = nextRetryAt
            self.voidedAt = voidedAt
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.lineItemsNextOffset = lineItemsNextOffset
            self.firstInvoice = firstInvoice
            self.newSalesAmount = newSalesAmount
            self.hasAdvanceCharges = hasAdvanceCharges
            self.offlinePaymentMethod = offlinePaymentMethod
            self.generatedAt = generatedAt
            self.expectedPaymentDate = expectedPaymentDate
            self.amountToCollect = amountToCollect
            self.roundOffAmount = roundOffAmount
            self.voidReasonCode = voidReasonCode
            self.taxCategory = taxCategory
            self.vatNumberPrefix = vatNumberPrefix
            self.channel = channel
            self.businessEntityId = businessEntityId
            self.exchangeRates = exchangeRates
            self.lineItems = lineItems
            self.lineItemTiers = lineItemTiers
            self.lineItemDiscounts = lineItemDiscounts
            self.lineItemTaxes = lineItemTaxes
            self.lineItemCredits = lineItemCredits
            self.lineItemAddresses = lineItemAddresses
            self.discounts = discounts
            self.taxes = taxes
            self.taxOrigin = taxOrigin
            self.linkedTaxesWithheld = linkedTaxesWithheld
            self.linkedPayments = linkedPayments
            self.referenceTransactions = referenceTransactions
            self.dunningAttempts = dunningAttempts
            self.appliedCredits = appliedCredits
            self.adjustmentCreditNotes = adjustmentCreditNotes
            self.issuedCreditNotes = issuedCreditNotes
            self.linkedOrders = linkedOrders
            self.notes = notes
            self.shippingAddress = shippingAddress
            self.billingAddress = billingAddress
            self.statementDescriptor = statementDescriptor
            self.einvoice = einvoice
            self.siteDetailsAtCreation = siteDetailsAtCreation
            self.additional = additional
        }
    }
}

extension Chargebee.Invoice.Status {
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

extension Chargebee.Invoice.PriceType {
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

extension Chargebee.Invoice.DunningStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "exhausted": .exhausted
            case "stopped": .stopped
            case "success": .success
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .exhausted: "exhausted"
        case .stopped: "stopped"
        case .success: "success"
        case .other(let value): value
        }
    }
}

extension Chargebee.Invoice.OfflinePaymentMethod {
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

extension Chargebee.Invoice.Channel {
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

extension Chargebee.Invoice.LineItems.PricingModel {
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

extension Chargebee.Invoice.LineItems.EntityType {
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

extension Chargebee.Invoice.LineItems.TaxExemptReason {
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

extension Chargebee.Invoice.LineItems.ProrationMode {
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

extension Chargebee.Invoice.LineItems {
    public enum PricingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flatFee
        case perUnit
        case tiered
        case volume
        case stairstep
        case other(String)
    }
}

extension Chargebee.Invoice.LineItems {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adhoc
        case planItemPrice
        case addonItemPrice
        case chargeItemPrice
        case other(String)
    }
}

extension Chargebee.Invoice.LineItems {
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

extension Chargebee.Invoice.LineItems {
    public enum ProrationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reset
        case delta
        case servicePeriodRevision
        case adjustedTerm
        case other(String)
    }
}

extension Chargebee.Invoice.LineItemTiers.PricingType {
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

extension Chargebee.Invoice.LineItemTiers {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perUnit
        case flatFee
        case package
        case other(String)
    }
}

extension Chargebee.Invoice.LineItemDiscounts.DiscountType {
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

extension Chargebee.Invoice.LineItemDiscounts {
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

extension Chargebee.Invoice.LineItemTaxes.TaxJurisType {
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

extension Chargebee.Invoice.LineItemTaxes {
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

extension Chargebee.Invoice.LineItemAddresses.ValidationStatus {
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

extension Chargebee.Invoice.LineItemAddresses {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.Invoice.Discounts.EntityType {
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

extension Chargebee.Invoice.Discounts.DiscountType {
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

extension Chargebee.Invoice.Discounts {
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

extension Chargebee.Invoice.Discounts {
    public enum DiscountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentage
        case other(String)
    }
}

extension Chargebee.Invoice.LinkedPayments.TxnStatus {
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

extension Chargebee.Invoice.LinkedPayments {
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

extension Chargebee.Invoice.ReferenceTransactions.TxnStatus {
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

extension Chargebee.Invoice.ReferenceTransactions.TxnType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authorization": .authorization
            case "payment": .payment
            case "refund": .refund
            case "payment_reversal": .paymentReversal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorization: "authorization"
        case .payment: "payment"
        case .refund: "refund"
        case .paymentReversal: "payment_reversal"
        case .other(let value): value
        }
    }
}

extension Chargebee.Invoice.ReferenceTransactions.AuthorizationReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "verification": .verification
            case "blocking_funds": .blockingFunds
            case "scheduled_capture": .scheduledCapture
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verification: "verification"
        case .blockingFunds: "blocking_funds"
        case .scheduledCapture: "scheduled_capture"
        case .other(let value): value
        }
    }
}

extension Chargebee.Invoice.ReferenceTransactions {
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

extension Chargebee.Invoice.ReferenceTransactions {
    public enum TxnType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorization
        case payment
        case refund
        case paymentReversal
        case other(String)
    }
}

extension Chargebee.Invoice.ReferenceTransactions {
    public enum AuthorizationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verification
        case blockingFunds
        case scheduledCapture
        case other(String)
    }
}

extension Chargebee.Invoice.DunningAttempts.DunningType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto_collect": .autoCollect
            case "offline": .offline
            case "direct_debit": .directDebit
            case "real_time_payments": .realTimePayments
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoCollect: "auto_collect"
        case .offline: "offline"
        case .directDebit: "direct_debit"
        case .realTimePayments: "real_time_payments"
        case .other(let value): value
        }
    }
}

extension Chargebee.Invoice.DunningAttempts.TxnStatus {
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

extension Chargebee.Invoice.DunningAttempts.RetryEngine {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "chargebee": .chargebee
            case "flexpay": .flexpay
            case "successplus": .successplus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chargebee: "chargebee"
        case .flexpay: "flexpay"
        case .successplus: "successplus"
        case .other(let value): value
        }
    }
}

extension Chargebee.Invoice.DunningAttempts {
    public enum DunningType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoCollect
        case offline
        case directDebit
        case realTimePayments
        case other(String)
    }
}

extension Chargebee.Invoice.DunningAttempts {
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

extension Chargebee.Invoice.DunningAttempts {
    public enum RetryEngine: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chargebee
        case flexpay
        case successplus
        case other(String)
    }
}

extension Chargebee.Invoice.AppliedCredits.CnReasonCode {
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

extension Chargebee.Invoice.AppliedCredits.CnStatus {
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

extension Chargebee.Invoice.AppliedCredits.TaxApplication {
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

extension Chargebee.Invoice.AppliedCredits {
    public enum CnReasonCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Chargebee.Invoice.AppliedCredits {
    public enum CnStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjusted
        case refunded
        case refundDue
        case voided
        case other(String)
    }
}

extension Chargebee.Invoice.AppliedCredits {
    public enum TaxApplication: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preTax
        case postTax
        case other(String)
    }
}

extension Chargebee.Invoice.AdjustmentCreditNotes.CnReasonCode {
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

extension Chargebee.Invoice.AdjustmentCreditNotes.CnStatus {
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

extension Chargebee.Invoice.AdjustmentCreditNotes {
    public enum CnReasonCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Chargebee.Invoice.AdjustmentCreditNotes {
    public enum CnStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjusted
        case refunded
        case refundDue
        case voided
        case other(String)
    }
}

extension Chargebee.Invoice.IssuedCreditNotes.CnReasonCode {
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

extension Chargebee.Invoice.IssuedCreditNotes.CnStatus {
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

extension Chargebee.Invoice.IssuedCreditNotes {
    public enum CnReasonCode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension Chargebee.Invoice.IssuedCreditNotes {
    public enum CnStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjusted
        case refunded
        case refundDue
        case voided
        case other(String)
    }
}

extension Chargebee.Invoice.LinkedOrders.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "new": .new
            case "processing": .processing
            case "complete": .complete
            case "cancelled": .cancelled
            case "voided": .voided
            case "queued": .queued
            case "awaiting_shipment": .awaitingShipment
            case "on_hold": .onHold
            case "delivered": .delivered
            case "shipped": .shipped
            case "partially_delivered": .partiallyDelivered
            case "returned": .returned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .new: "new"
        case .processing: "processing"
        case .complete: "complete"
        case .cancelled: "cancelled"
        case .voided: "voided"
        case .queued: "queued"
        case .awaitingShipment: "awaiting_shipment"
        case .onHold: "on_hold"
        case .delivered: "delivered"
        case .shipped: "shipped"
        case .partiallyDelivered: "partially_delivered"
        case .returned: "returned"
        case .other(let value): value
        }
    }
}

extension Chargebee.Invoice.LinkedOrders.OrderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "manual": .manual
            case "system_generated": .systemGenerated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "manual"
        case .systemGenerated: "system_generated"
        case .other(let value): value
        }
    }
}

extension Chargebee.Invoice.LinkedOrders {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case new
        case processing
        case complete
        case cancelled
        case voided
        case queued
        case awaitingShipment
        case onHold
        case delivered
        case shipped
        case partiallyDelivered
        case returned
        case other(String)
    }
}

extension Chargebee.Invoice.LinkedOrders {
    public enum OrderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case systemGenerated
        case other(String)
    }
}

extension Chargebee.Invoice.Notes.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "coupon": .coupon
            case "subscription": .subscription
            case "customer": .customer
            case "plan_item_price": .planItemPrice
            case "addon_item_price": .addonItemPrice
            case "charge_item_price": .chargeItemPrice
            case "tax": .tax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .coupon: "coupon"
        case .subscription: "subscription"
        case .customer: "customer"
        case .planItemPrice: "plan_item_price"
        case .addonItemPrice: "addon_item_price"
        case .chargeItemPrice: "charge_item_price"
        case .tax: "tax"
        case .other(let value): value
        }
    }
}

extension Chargebee.Invoice.Notes {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case coupon
        case subscription
        case customer
        case planItemPrice
        case addonItemPrice
        case chargeItemPrice
        case tax
        case other(String)
    }
}

extension Chargebee.Invoice.ShippingAddress.ValidationStatus {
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

extension Chargebee.Invoice.ShippingAddress {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.Invoice.BillingAddress.ValidationStatus {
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

extension Chargebee.Invoice.BillingAddress {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.Invoice.Einvoice.Status {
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

extension Chargebee.Invoice.Einvoice {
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

extension Chargebee.Invoice {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case paid
        case posted
        case paymentDue
        case notPaid
        case voided
        case pending
        case other(String)
    }
}

extension Chargebee.Invoice {
    public enum PriceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case taxExclusive
        case taxInclusive
        case other(String)
    }
}

extension Chargebee.Invoice {
    public enum DunningStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case exhausted
        case stopped
        case success
        case other(String)
    }
}

extension Chargebee.Invoice {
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

extension Chargebee.Invoice {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case web
        case appStore
        case playStore
        case other(String)
    }
}

extension Chargebee.Invoice {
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

extension Chargebee.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var dateFrom: Int64
        public var dateTo: Int64
        public var unitAmount: Int64
        public var isTaxed: Bool
        public var description: String
        public var entityType: Chargebee.Invoice.LineItems.EntityType
        public var id: String?
        public var subscriptionId: String?
        public var quantity: Int32?
        public var amount: Int64?
        public var pricingModel: Chargebee.Invoice.LineItems.PricingModel?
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
        public var taxExemptReason: Chargebee.Invoice.LineItems.TaxExemptReason?
        public var entityId: String?
        public var customerId: String?
        public var prorationMode: Chargebee.Invoice.LineItems.ProrationMode?

        public init(
            dateFrom: Int64,
            dateTo: Int64,
            unitAmount: Int64,
            isTaxed: Bool,
            description: String,
            entityType: Chargebee.Invoice.LineItems.EntityType,
            id: String? = nil,
            subscriptionId: String? = nil,
            quantity: Int32? = nil,
            amount: Int64? = nil,
            pricingModel: Chargebee.Invoice.LineItems.PricingModel? = nil,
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
            taxExemptReason: Chargebee.Invoice.LineItems.TaxExemptReason? = nil,
            entityId: String? = nil,
            customerId: String? = nil,
            prorationMode: Chargebee.Invoice.LineItems.ProrationMode? = nil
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

extension Chargebee.Invoice {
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
        public var pricingType: Chargebee.Invoice.LineItemTiers.PricingType?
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
            pricingType: Chargebee.Invoice.LineItemTiers.PricingType? = nil,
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

extension Chargebee.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemDiscounts: Hashable, Sendable, JSON.Coded {
        public var lineItemId: String
        public var discountType: Chargebee.Invoice.LineItemDiscounts.DiscountType
        public var discountAmount: Int64
        public var couponId: String?
        public var entityId: String?

        public init(lineItemId: String, discountType: Chargebee.Invoice.LineItemDiscounts.DiscountType, discountAmount: Int64, couponId: String? = nil, entityId: String? = nil) {
            self.lineItemId = lineItemId
            self.discountType = discountType
            self.discountAmount = discountAmount
            self.couponId = couponId
            self.entityId = entityId
        }
    }
}

extension Chargebee.Invoice {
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
        public var taxJurisType: Chargebee.Invoice.LineItemTaxes.TaxJurisType?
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
            taxJurisType: Chargebee.Invoice.LineItemTaxes.TaxJurisType? = nil,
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

extension Chargebee.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemCredits: Hashable, Sendable, JSON.Coded {
        public var cnId: String
        public var appliedAmount: Double
        public var lineItemId: String?

        public init(cnId: String, appliedAmount: Double, lineItemId: String? = nil) {
            self.cnId = cnId
            self.appliedAmount = appliedAmount
            self.lineItemId = lineItemId
        }
    }
}

extension Chargebee.Invoice {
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
        public var validationStatus: Chargebee.Invoice.LineItemAddresses.ValidationStatus?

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
            validationStatus: Chargebee.Invoice.LineItemAddresses.ValidationStatus? = nil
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

extension Chargebee.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var entityType: Chargebee.Invoice.Discounts.EntityType
        public var description: String?
        public var lineItemId: String?
        public var discountType: Chargebee.Invoice.Discounts.DiscountType?
        public var entityId: String?
        public var couponSetCode: String?

        public init(
            amount: Int64,
            entityType: Chargebee.Invoice.Discounts.EntityType,
            description: String? = nil,
            lineItemId: String? = nil,
            discountType: Chargebee.Invoice.Discounts.DiscountType? = nil,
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

extension Chargebee.Invoice {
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

extension Chargebee.Invoice {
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

extension Chargebee.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedTaxesWithheld: Hashable, Sendable, JSON.Coded {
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

extension Chargebee.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedPayments: Hashable, Sendable, JSON.Coded {
        public var txnId: String
        public var appliedAmount: Int64
        public var appliedAt: Int64
        public var txnStatus: Chargebee.Invoice.LinkedPayments.TxnStatus?
        public var txnDate: Int64?
        public var txnAmount: Int64?

        public init(txnId: String, appliedAmount: Int64, appliedAt: Int64, txnStatus: Chargebee.Invoice.LinkedPayments.TxnStatus? = nil, txnDate: Int64? = nil, txnAmount: Int64? = nil) {
            self.txnId = txnId
            self.appliedAmount = appliedAmount
            self.appliedAt = appliedAt
            self.txnStatus = txnStatus
            self.txnDate = txnDate
            self.txnAmount = txnAmount
        }
    }
}

extension Chargebee.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferenceTransactions: Hashable, Sendable, JSON.Coded {
        public var appliedAmount: Int64
        public var appliedAt: Int64
        public var txnId: String
        public var txnType: Chargebee.Invoice.ReferenceTransactions.TxnType
        public var txnStatus: Chargebee.Invoice.ReferenceTransactions.TxnStatus?
        public var txnDate: Int64?
        public var txnAmount: Int64?
        public var amountCapturable: Int64?
        public var authorizationReason: Chargebee.Invoice.ReferenceTransactions.AuthorizationReason?

        public init(
            appliedAmount: Int64,
            appliedAt: Int64,
            txnId: String,
            txnType: Chargebee.Invoice.ReferenceTransactions.TxnType,
            txnStatus: Chargebee.Invoice.ReferenceTransactions.TxnStatus? = nil,
            txnDate: Int64? = nil,
            txnAmount: Int64? = nil,
            amountCapturable: Int64? = nil,
            authorizationReason: Chargebee.Invoice.ReferenceTransactions.AuthorizationReason? = nil
        ) {
            self.appliedAmount = appliedAmount
            self.appliedAt = appliedAt
            self.txnId = txnId
            self.txnType = txnType
            self.txnStatus = txnStatus
            self.txnDate = txnDate
            self.txnAmount = txnAmount
            self.amountCapturable = amountCapturable
            self.authorizationReason = authorizationReason
        }
    }
}

extension Chargebee.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DunningAttempts: Hashable, Sendable, JSON.Coded {
        public var attempt: Int32
        public var dunningType: Chargebee.Invoice.DunningAttempts.DunningType
        public var transactionId: String?
        public var createdAt: Int64?
        public var txnStatus: Chargebee.Invoice.DunningAttempts.TxnStatus?
        public var txnAmount: Int64?
        public var retryEngine: Chargebee.Invoice.DunningAttempts.RetryEngine?

        public init(
            attempt: Int32,
            dunningType: Chargebee.Invoice.DunningAttempts.DunningType,
            transactionId: String? = nil,
            createdAt: Int64? = nil,
            txnStatus: Chargebee.Invoice.DunningAttempts.TxnStatus? = nil,
            txnAmount: Int64? = nil,
            retryEngine: Chargebee.Invoice.DunningAttempts.RetryEngine? = nil
        ) {
            self.attempt = attempt
            self.dunningType = dunningType
            self.transactionId = transactionId
            self.createdAt = createdAt
            self.txnStatus = txnStatus
            self.txnAmount = txnAmount
            self.retryEngine = retryEngine
        }
    }
}

extension Chargebee.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppliedCredits: Hashable, Sendable, JSON.Coded {
        public var cnId: String
        public var appliedAmount: Int64
        public var appliedAt: Int64
        public var cnStatus: Chargebee.Invoice.AppliedCredits.CnStatus
        public var cnReasonCode: Chargebee.Invoice.AppliedCredits.CnReasonCode?
        public var cnCreateReasonCode: String?
        public var cnDate: Int64?
        public var taxApplication: Chargebee.Invoice.AppliedCredits.TaxApplication?

        public init(
            cnId: String,
            appliedAmount: Int64,
            appliedAt: Int64,
            cnStatus: Chargebee.Invoice.AppliedCredits.CnStatus,
            cnReasonCode: Chargebee.Invoice.AppliedCredits.CnReasonCode? = nil,
            cnCreateReasonCode: String? = nil,
            cnDate: Int64? = nil,
            taxApplication: Chargebee.Invoice.AppliedCredits.TaxApplication? = nil
        ) {
            self.cnId = cnId
            self.appliedAmount = appliedAmount
            self.appliedAt = appliedAt
            self.cnStatus = cnStatus
            self.cnReasonCode = cnReasonCode
            self.cnCreateReasonCode = cnCreateReasonCode
            self.cnDate = cnDate
            self.taxApplication = taxApplication
        }
    }
}

extension Chargebee.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdjustmentCreditNotes: Hashable, Sendable, JSON.Coded {
        public var cnId: String
        public var cnStatus: Chargebee.Invoice.AdjustmentCreditNotes.CnStatus
        public var cnReasonCode: Chargebee.Invoice.AdjustmentCreditNotes.CnReasonCode?
        public var cnCreateReasonCode: String?
        public var cnDate: Int64?
        public var cnTotal: Int64?

        public init(
            cnId: String,
            cnStatus: Chargebee.Invoice.AdjustmentCreditNotes.CnStatus,
            cnReasonCode: Chargebee.Invoice.AdjustmentCreditNotes.CnReasonCode? = nil,
            cnCreateReasonCode: String? = nil,
            cnDate: Int64? = nil,
            cnTotal: Int64? = nil
        ) {
            self.cnId = cnId
            self.cnStatus = cnStatus
            self.cnReasonCode = cnReasonCode
            self.cnCreateReasonCode = cnCreateReasonCode
            self.cnDate = cnDate
            self.cnTotal = cnTotal
        }
    }
}

extension Chargebee.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuedCreditNotes: Hashable, Sendable, JSON.Coded {
        public var cnId: String
        public var cnStatus: Chargebee.Invoice.IssuedCreditNotes.CnStatus
        public var cnReasonCode: Chargebee.Invoice.IssuedCreditNotes.CnReasonCode?
        public var cnCreateReasonCode: String?
        public var cnDate: Int64?
        public var cnTotal: Int64?

        public init(
            cnId: String,
            cnStatus: Chargebee.Invoice.IssuedCreditNotes.CnStatus,
            cnReasonCode: Chargebee.Invoice.IssuedCreditNotes.CnReasonCode? = nil,
            cnCreateReasonCode: String? = nil,
            cnDate: Int64? = nil,
            cnTotal: Int64? = nil
        ) {
            self.cnId = cnId
            self.cnStatus = cnStatus
            self.cnReasonCode = cnReasonCode
            self.cnCreateReasonCode = cnCreateReasonCode
            self.cnDate = cnDate
            self.cnTotal = cnTotal
        }
    }
}

extension Chargebee.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedOrders: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Int64
        public var documentNumber: String?
        public var status: Chargebee.Invoice.LinkedOrders.Status?
        public var orderType: Chargebee.Invoice.LinkedOrders.OrderType?
        public var referenceId: String?
        public var fulfillmentStatus: String?
        public var batchId: String?

        public init(
            id: String,
            createdAt: Int64,
            documentNumber: String? = nil,
            status: Chargebee.Invoice.LinkedOrders.Status? = nil,
            orderType: Chargebee.Invoice.LinkedOrders.OrderType? = nil,
            referenceId: String? = nil,
            fulfillmentStatus: String? = nil,
            batchId: String? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.documentNumber = documentNumber
            self.status = status
            self.orderType = orderType
            self.referenceId = referenceId
            self.fulfillmentStatus = fulfillmentStatus
            self.batchId = batchId
        }
    }
}

extension Chargebee.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notes: Hashable, Sendable, JSON.Coded {
        public var note: String
        public var entityId: String?
        public var entityType: Chargebee.Invoice.Notes.EntityType?

        public init(note: String, entityId: String? = nil, entityType: Chargebee.Invoice.Notes.EntityType? = nil) {
            self.note = note
            self.entityId = entityId
            self.entityType = entityType
        }
    }
}

extension Chargebee.Invoice {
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
        public var validationStatus: Chargebee.Invoice.ShippingAddress.ValidationStatus?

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
            validationStatus: Chargebee.Invoice.ShippingAddress.ValidationStatus? = nil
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

extension Chargebee.Invoice {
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
        public var validationStatus: Chargebee.Invoice.BillingAddress.ValidationStatus?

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
            validationStatus: Chargebee.Invoice.BillingAddress.ValidationStatus? = nil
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

extension Chargebee.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatementDescriptor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var descriptor: String?

        public init(id: String, descriptor: String? = nil) {
            self.id = id
            self.descriptor = descriptor
        }
    }
}

extension Chargebee.Invoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Einvoice: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Chargebee.Invoice.Einvoice.Status
        public var referenceId: String?
        public var referenceNumber: String?
        public var message: String?
        public var providerReferences: [JSON]?

        public init(id: String, status: Chargebee.Invoice.Einvoice.Status, referenceId: String? = nil, referenceNumber: String? = nil, message: String? = nil, providerReferences: [JSON]? = nil) {
            self.id = id
            self.status = status
            self.referenceId = referenceId
            self.referenceNumber = referenceNumber
            self.message = message
            self.providerReferences = providerReferences
        }
    }
}

extension Chargebee.Invoice {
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
