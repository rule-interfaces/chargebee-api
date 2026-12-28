public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Estimate: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64
        public var subscriptionEstimate: Chargebee.Estimate.SubscriptionEstimate?
        public var subscriptionEstimates: [Chargebee.Estimate.SubscriptionEstimates]?
        public var invoiceEstimate: Chargebee.Estimate.InvoiceEstimate?
        public var invoiceEstimates: [Chargebee.Estimate.InvoiceEstimates]?
        public var paymentScheduleEstimates: [Chargebee.Estimate.PaymentScheduleEstimates]?
        public var nextInvoiceEstimate: Chargebee.Estimate.NextInvoiceEstimate?
        public var creditNoteEstimates: [Chargebee.Estimate.CreditNoteEstimates]?
        public var unbilledChargeEstimates: [Chargebee.Estimate.UnbilledChargeEstimates]?

        @inline(never)
        public init(
            createdAt: Int64,
            subscriptionEstimate: Chargebee.Estimate.SubscriptionEstimate? = nil,
            subscriptionEstimates: [Chargebee.Estimate.SubscriptionEstimates]? = nil,
            invoiceEstimate: Chargebee.Estimate.InvoiceEstimate? = nil,
            invoiceEstimates: [Chargebee.Estimate.InvoiceEstimates]? = nil,
            paymentScheduleEstimates: [Chargebee.Estimate.PaymentScheduleEstimates]? = nil,
            nextInvoiceEstimate: Chargebee.Estimate.NextInvoiceEstimate? = nil,
            creditNoteEstimates: [Chargebee.Estimate.CreditNoteEstimates]? = nil,
            unbilledChargeEstimates: [Chargebee.Estimate.UnbilledChargeEstimates]? = nil
        ) {
            self.createdAt = createdAt
            self.subscriptionEstimate = subscriptionEstimate
            self.subscriptionEstimates = subscriptionEstimates
            self.invoiceEstimate = invoiceEstimate
            self.invoiceEstimates = invoiceEstimates
            self.paymentScheduleEstimates = paymentScheduleEstimates
            self.nextInvoiceEstimate = nextInvoiceEstimate
            self.creditNoteEstimates = creditNoteEstimates
            self.unbilledChargeEstimates = unbilledChargeEstimates
        }
    }
}

extension Chargebee.Estimate.SubscriptionEstimate.Status {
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

extension Chargebee.Estimate.SubscriptionEstimate.TrialEndAction {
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

extension Chargebee.Estimate.SubscriptionEstimate.ShippingAddress.ValidationStatus {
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

extension Chargebee.Estimate.SubscriptionEstimate.ShippingAddress {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.Estimate.SubscriptionEstimate.ContractTerm.Status {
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

extension Chargebee.Estimate.SubscriptionEstimate.ContractTerm.ActionAtTermEnd {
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

extension Chargebee.Estimate.SubscriptionEstimate.ContractTerm {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case completed
        case cancelled
        case terminated
        case other(String)
    }
}

extension Chargebee.Estimate.SubscriptionEstimate.ContractTerm {
    public enum ActionAtTermEnd: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
        case renewOnce
        case other(String)
    }
}

extension Chargebee.Estimate.SubscriptionEstimate {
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

extension Chargebee.Estimate.SubscriptionEstimate {
    public enum TrialEndAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case siteDefault
        case planDefault
        case activateSubscription
        case cancelSubscription
        case other(String)
    }
}

extension Chargebee.Estimate.SubscriptionEstimate {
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
        public var validationStatus: Chargebee.Estimate.SubscriptionEstimate.ShippingAddress.ValidationStatus?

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
            validationStatus: Chargebee.Estimate.SubscriptionEstimate.ShippingAddress.ValidationStatus? = nil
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

extension Chargebee.Estimate.SubscriptionEstimate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContractTerm: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Chargebee.Estimate.SubscriptionEstimate.ContractTerm.Status
        public var contractStart: Int64
        public var contractEnd: Int64
        public var billingCycle: Int32
        public var actionAtTermEnd: Chargebee.Estimate.SubscriptionEstimate.ContractTerm.ActionAtTermEnd
        public var totalContractValue: Int64
        public var totalContractValueBeforeTax: Int64
        public var createdAt: Int64
        public var subscriptionId: String
        public var cancellationCutoffPeriod: Int32?
        public var remainingBillingCycles: Int32?

        public init(
            id: String,
            status: Chargebee.Estimate.SubscriptionEstimate.ContractTerm.Status,
            contractStart: Int64,
            contractEnd: Int64,
            billingCycle: Int32,
            actionAtTermEnd: Chargebee.Estimate.SubscriptionEstimate.ContractTerm.ActionAtTermEnd,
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

extension Chargebee.Estimate.SubscriptionEstimates.Status {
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

extension Chargebee.Estimate.SubscriptionEstimates.TrialEndAction {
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

extension Chargebee.Estimate.SubscriptionEstimates.ShippingAddress.ValidationStatus {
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

extension Chargebee.Estimate.SubscriptionEstimates.ShippingAddress {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.Estimate.SubscriptionEstimates.ContractTerm.Status {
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

extension Chargebee.Estimate.SubscriptionEstimates.ContractTerm.ActionAtTermEnd {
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

extension Chargebee.Estimate.SubscriptionEstimates.ContractTerm {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case completed
        case cancelled
        case terminated
        case other(String)
    }
}

extension Chargebee.Estimate.SubscriptionEstimates.ContractTerm {
    public enum ActionAtTermEnd: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
        case renewOnce
        case other(String)
    }
}

extension Chargebee.Estimate.SubscriptionEstimates {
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

extension Chargebee.Estimate.SubscriptionEstimates {
    public enum TrialEndAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case siteDefault
        case planDefault
        case activateSubscription
        case cancelSubscription
        case other(String)
    }
}

extension Chargebee.Estimate.SubscriptionEstimates {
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
        public var validationStatus: Chargebee.Estimate.SubscriptionEstimates.ShippingAddress.ValidationStatus?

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
            validationStatus: Chargebee.Estimate.SubscriptionEstimates.ShippingAddress.ValidationStatus? = nil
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

extension Chargebee.Estimate.SubscriptionEstimates {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContractTerm: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Chargebee.Estimate.SubscriptionEstimates.ContractTerm.Status
        public var contractStart: Int64
        public var contractEnd: Int64
        public var billingCycle: Int32
        public var actionAtTermEnd: Chargebee.Estimate.SubscriptionEstimates.ContractTerm.ActionAtTermEnd
        public var totalContractValue: Int64
        public var totalContractValueBeforeTax: Int64
        public var createdAt: Int64
        public var subscriptionId: String
        public var cancellationCutoffPeriod: Int32?
        public var remainingBillingCycles: Int32?

        public init(
            id: String,
            status: Chargebee.Estimate.SubscriptionEstimates.ContractTerm.Status,
            contractStart: Int64,
            contractEnd: Int64,
            billingCycle: Int32,
            actionAtTermEnd: Chargebee.Estimate.SubscriptionEstimates.ContractTerm.ActionAtTermEnd,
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

extension Chargebee.Estimate.InvoiceEstimate.PriceType {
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

extension Chargebee.Estimate.InvoiceEstimate.LineItems.PricingModel {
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

extension Chargebee.Estimate.InvoiceEstimate.LineItems.EntityType {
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

extension Chargebee.Estimate.InvoiceEstimate.LineItems.TaxExemptReason {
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

extension Chargebee.Estimate.InvoiceEstimate.LineItems.ProrationMode {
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

extension Chargebee.Estimate.InvoiceEstimate.LineItems {
    public enum PricingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flatFee
        case perUnit
        case tiered
        case volume
        case stairstep
        case other(String)
    }
}

extension Chargebee.Estimate.InvoiceEstimate.LineItems {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adhoc
        case planItemPrice
        case addonItemPrice
        case chargeItemPrice
        case other(String)
    }
}

extension Chargebee.Estimate.InvoiceEstimate.LineItems {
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

extension Chargebee.Estimate.InvoiceEstimate.LineItems {
    public enum ProrationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reset
        case delta
        case servicePeriodRevision
        case adjustedTerm
        case other(String)
    }
}

extension Chargebee.Estimate.InvoiceEstimate.LineItemTiers.PricingType {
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

extension Chargebee.Estimate.InvoiceEstimate.LineItemTiers {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perUnit
        case flatFee
        case package
        case other(String)
    }
}

extension Chargebee.Estimate.InvoiceEstimate.LineItemDiscounts.DiscountType {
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

extension Chargebee.Estimate.InvoiceEstimate.LineItemDiscounts {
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

extension Chargebee.Estimate.InvoiceEstimate.LineItemTaxes.TaxJurisType {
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

extension Chargebee.Estimate.InvoiceEstimate.LineItemTaxes {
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

extension Chargebee.Estimate.InvoiceEstimate.LineItemAddresses.ValidationStatus {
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

extension Chargebee.Estimate.InvoiceEstimate.LineItemAddresses {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.Estimate.InvoiceEstimate.Discounts.EntityType {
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

extension Chargebee.Estimate.InvoiceEstimate.Discounts.DiscountType {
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

extension Chargebee.Estimate.InvoiceEstimate.Discounts {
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

extension Chargebee.Estimate.InvoiceEstimate.Discounts {
    public enum DiscountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentage
        case other(String)
    }
}

extension Chargebee.Estimate.InvoiceEstimate {
    public enum PriceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case taxExclusive
        case taxInclusive
        case other(String)
    }
}

extension Chargebee.Estimate.InvoiceEstimate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var dateFrom: Int64
        public var dateTo: Int64
        public var unitAmount: Int64
        public var isTaxed: Bool
        public var description: String
        public var entityType: Chargebee.Estimate.InvoiceEstimate.LineItems.EntityType
        public var id: String?
        public var subscriptionId: String?
        public var quantity: Int32?
        public var amount: Int64?
        public var pricingModel: Chargebee.Estimate.InvoiceEstimate.LineItems.PricingModel?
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
        public var taxExemptReason: Chargebee.Estimate.InvoiceEstimate.LineItems.TaxExemptReason?
        public var entityId: String?
        public var customerId: String?
        public var prorationMode: Chargebee.Estimate.InvoiceEstimate.LineItems.ProrationMode?

        public init(
            dateFrom: Int64,
            dateTo: Int64,
            unitAmount: Int64,
            isTaxed: Bool,
            description: String,
            entityType: Chargebee.Estimate.InvoiceEstimate.LineItems.EntityType,
            id: String? = nil,
            subscriptionId: String? = nil,
            quantity: Int32? = nil,
            amount: Int64? = nil,
            pricingModel: Chargebee.Estimate.InvoiceEstimate.LineItems.PricingModel? = nil,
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
            taxExemptReason: Chargebee.Estimate.InvoiceEstimate.LineItems.TaxExemptReason? = nil,
            entityId: String? = nil,
            customerId: String? = nil,
            prorationMode: Chargebee.Estimate.InvoiceEstimate.LineItems.ProrationMode? = nil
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

extension Chargebee.Estimate.InvoiceEstimate {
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
        public var pricingType: Chargebee.Estimate.InvoiceEstimate.LineItemTiers.PricingType?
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
            pricingType: Chargebee.Estimate.InvoiceEstimate.LineItemTiers.PricingType? = nil,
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

extension Chargebee.Estimate.InvoiceEstimate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemDiscounts: Hashable, Sendable, JSON.Coded {
        public var lineItemId: String
        public var discountType: Chargebee.Estimate.InvoiceEstimate.LineItemDiscounts.DiscountType
        public var discountAmount: Int64
        public var couponId: String?
        public var entityId: String?

        public init(lineItemId: String, discountType: Chargebee.Estimate.InvoiceEstimate.LineItemDiscounts.DiscountType, discountAmount: Int64, couponId: String? = nil, entityId: String? = nil) {
            self.lineItemId = lineItemId
            self.discountType = discountType
            self.discountAmount = discountAmount
            self.couponId = couponId
            self.entityId = entityId
        }
    }
}

extension Chargebee.Estimate.InvoiceEstimate {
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
        public var taxJurisType: Chargebee.Estimate.InvoiceEstimate.LineItemTaxes.TaxJurisType?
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
            taxJurisType: Chargebee.Estimate.InvoiceEstimate.LineItemTaxes.TaxJurisType? = nil,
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

extension Chargebee.Estimate.InvoiceEstimate {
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

extension Chargebee.Estimate.InvoiceEstimate {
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
        public var validationStatus: Chargebee.Estimate.InvoiceEstimate.LineItemAddresses.ValidationStatus?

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
            validationStatus: Chargebee.Estimate.InvoiceEstimate.LineItemAddresses.ValidationStatus? = nil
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

extension Chargebee.Estimate.InvoiceEstimate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var entityType: Chargebee.Estimate.InvoiceEstimate.Discounts.EntityType
        public var description: String?
        public var lineItemId: String?
        public var discountType: Chargebee.Estimate.InvoiceEstimate.Discounts.DiscountType?
        public var entityId: String?
        public var couponSetCode: String?

        public init(
            amount: Int64,
            entityType: Chargebee.Estimate.InvoiceEstimate.Discounts.EntityType,
            description: String? = nil,
            lineItemId: String? = nil,
            discountType: Chargebee.Estimate.InvoiceEstimate.Discounts.DiscountType? = nil,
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

extension Chargebee.Estimate.InvoiceEstimate {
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

extension Chargebee.Estimate.InvoiceEstimates.PriceType {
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

extension Chargebee.Estimate.InvoiceEstimates.LineItems.PricingModel {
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

extension Chargebee.Estimate.InvoiceEstimates.LineItems.EntityType {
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

extension Chargebee.Estimate.InvoiceEstimates.LineItems.TaxExemptReason {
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

extension Chargebee.Estimate.InvoiceEstimates.LineItems.ProrationMode {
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

extension Chargebee.Estimate.InvoiceEstimates.LineItems {
    public enum PricingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flatFee
        case perUnit
        case tiered
        case volume
        case stairstep
        case other(String)
    }
}

extension Chargebee.Estimate.InvoiceEstimates.LineItems {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adhoc
        case planItemPrice
        case addonItemPrice
        case chargeItemPrice
        case other(String)
    }
}

extension Chargebee.Estimate.InvoiceEstimates.LineItems {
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

extension Chargebee.Estimate.InvoiceEstimates.LineItems {
    public enum ProrationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reset
        case delta
        case servicePeriodRevision
        case adjustedTerm
        case other(String)
    }
}

extension Chargebee.Estimate.InvoiceEstimates.LineItemTiers.PricingType {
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

extension Chargebee.Estimate.InvoiceEstimates.LineItemTiers {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perUnit
        case flatFee
        case package
        case other(String)
    }
}

extension Chargebee.Estimate.InvoiceEstimates.LineItemDiscounts.DiscountType {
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

extension Chargebee.Estimate.InvoiceEstimates.LineItemDiscounts {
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

extension Chargebee.Estimate.InvoiceEstimates.LineItemTaxes.TaxJurisType {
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

extension Chargebee.Estimate.InvoiceEstimates.LineItemTaxes {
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

extension Chargebee.Estimate.InvoiceEstimates.LineItemAddresses.ValidationStatus {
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

extension Chargebee.Estimate.InvoiceEstimates.LineItemAddresses {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.Estimate.InvoiceEstimates.Discounts.EntityType {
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

extension Chargebee.Estimate.InvoiceEstimates.Discounts.DiscountType {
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

extension Chargebee.Estimate.InvoiceEstimates.Discounts {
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

extension Chargebee.Estimate.InvoiceEstimates.Discounts {
    public enum DiscountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentage
        case other(String)
    }
}

extension Chargebee.Estimate.InvoiceEstimates {
    public enum PriceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case taxExclusive
        case taxInclusive
        case other(String)
    }
}

extension Chargebee.Estimate.InvoiceEstimates {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var dateFrom: Int64
        public var dateTo: Int64
        public var unitAmount: Int64
        public var isTaxed: Bool
        public var description: String
        public var entityType: Chargebee.Estimate.InvoiceEstimates.LineItems.EntityType
        public var id: String?
        public var subscriptionId: String?
        public var quantity: Int32?
        public var amount: Int64?
        public var pricingModel: Chargebee.Estimate.InvoiceEstimates.LineItems.PricingModel?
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
        public var taxExemptReason: Chargebee.Estimate.InvoiceEstimates.LineItems.TaxExemptReason?
        public var entityId: String?
        public var customerId: String?
        public var prorationMode: Chargebee.Estimate.InvoiceEstimates.LineItems.ProrationMode?

        public init(
            dateFrom: Int64,
            dateTo: Int64,
            unitAmount: Int64,
            isTaxed: Bool,
            description: String,
            entityType: Chargebee.Estimate.InvoiceEstimates.LineItems.EntityType,
            id: String? = nil,
            subscriptionId: String? = nil,
            quantity: Int32? = nil,
            amount: Int64? = nil,
            pricingModel: Chargebee.Estimate.InvoiceEstimates.LineItems.PricingModel? = nil,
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
            taxExemptReason: Chargebee.Estimate.InvoiceEstimates.LineItems.TaxExemptReason? = nil,
            entityId: String? = nil,
            customerId: String? = nil,
            prorationMode: Chargebee.Estimate.InvoiceEstimates.LineItems.ProrationMode? = nil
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

extension Chargebee.Estimate.InvoiceEstimates {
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
        public var pricingType: Chargebee.Estimate.InvoiceEstimates.LineItemTiers.PricingType?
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
            pricingType: Chargebee.Estimate.InvoiceEstimates.LineItemTiers.PricingType? = nil,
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

extension Chargebee.Estimate.InvoiceEstimates {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemDiscounts: Hashable, Sendable, JSON.Coded {
        public var lineItemId: String
        public var discountType: Chargebee.Estimate.InvoiceEstimates.LineItemDiscounts.DiscountType
        public var discountAmount: Int64
        public var couponId: String?
        public var entityId: String?

        public init(lineItemId: String, discountType: Chargebee.Estimate.InvoiceEstimates.LineItemDiscounts.DiscountType, discountAmount: Int64, couponId: String? = nil, entityId: String? = nil) {
            self.lineItemId = lineItemId
            self.discountType = discountType
            self.discountAmount = discountAmount
            self.couponId = couponId
            self.entityId = entityId
        }
    }
}

extension Chargebee.Estimate.InvoiceEstimates {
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
        public var taxJurisType: Chargebee.Estimate.InvoiceEstimates.LineItemTaxes.TaxJurisType?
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
            taxJurisType: Chargebee.Estimate.InvoiceEstimates.LineItemTaxes.TaxJurisType? = nil,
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

extension Chargebee.Estimate.InvoiceEstimates {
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

extension Chargebee.Estimate.InvoiceEstimates {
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
        public var validationStatus: Chargebee.Estimate.InvoiceEstimates.LineItemAddresses.ValidationStatus?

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
            validationStatus: Chargebee.Estimate.InvoiceEstimates.LineItemAddresses.ValidationStatus? = nil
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

extension Chargebee.Estimate.InvoiceEstimates {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var entityType: Chargebee.Estimate.InvoiceEstimates.Discounts.EntityType
        public var description: String?
        public var lineItemId: String?
        public var discountType: Chargebee.Estimate.InvoiceEstimates.Discounts.DiscountType?
        public var entityId: String?
        public var couponSetCode: String?

        public init(
            amount: Int64,
            entityType: Chargebee.Estimate.InvoiceEstimates.Discounts.EntityType,
            description: String? = nil,
            lineItemId: String? = nil,
            discountType: Chargebee.Estimate.InvoiceEstimates.Discounts.DiscountType? = nil,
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

extension Chargebee.Estimate.InvoiceEstimates {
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

extension Chargebee.Estimate.PaymentScheduleEstimates.EntityType {
    public var description: String { rawValue }
}

extension Chargebee.Estimate.PaymentScheduleEstimates.ScheduleEntries.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "posted": .posted
            case "payment_due": .paymentDue
            case "paid": .paid
            case "voided": .voided
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .posted: "posted"
        case .paymentDue: "payment_due"
        case .paid: "paid"
        case .voided: "voided"
        case .other(let value): value
        }
    }
}

extension Chargebee.Estimate.PaymentScheduleEstimates.ScheduleEntries {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case posted
        case paymentDue
        case paid
        case voided
        case other(String)
    }
}

extension Chargebee.Estimate.PaymentScheduleEstimates {
    public enum EntityType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invoice
    }
}

extension Chargebee.Estimate.PaymentScheduleEstimates {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleEntries: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var date: Int64
        public var amount: Int64
        public var scheduledAmount: Int64
        public var status: Chargebee.Estimate.PaymentScheduleEstimates.ScheduleEntries.Status

        public init(id: String, date: Int64, amount: Int64, scheduledAmount: Int64, status: Chargebee.Estimate.PaymentScheduleEstimates.ScheduleEntries.Status) {
            self.id = id
            self.date = date
            self.amount = amount
            self.scheduledAmount = scheduledAmount
            self.status = status
        }
    }
}

extension Chargebee.Estimate.NextInvoiceEstimate.PriceType {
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

extension Chargebee.Estimate.NextInvoiceEstimate.LineItems.PricingModel {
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

extension Chargebee.Estimate.NextInvoiceEstimate.LineItems.EntityType {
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

extension Chargebee.Estimate.NextInvoiceEstimate.LineItems.TaxExemptReason {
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

extension Chargebee.Estimate.NextInvoiceEstimate.LineItems.ProrationMode {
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

extension Chargebee.Estimate.NextInvoiceEstimate.LineItems {
    public enum PricingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flatFee
        case perUnit
        case tiered
        case volume
        case stairstep
        case other(String)
    }
}

extension Chargebee.Estimate.NextInvoiceEstimate.LineItems {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adhoc
        case planItemPrice
        case addonItemPrice
        case chargeItemPrice
        case other(String)
    }
}

extension Chargebee.Estimate.NextInvoiceEstimate.LineItems {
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

extension Chargebee.Estimate.NextInvoiceEstimate.LineItems {
    public enum ProrationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reset
        case delta
        case servicePeriodRevision
        case adjustedTerm
        case other(String)
    }
}

extension Chargebee.Estimate.NextInvoiceEstimate.LineItemTiers.PricingType {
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

extension Chargebee.Estimate.NextInvoiceEstimate.LineItemTiers {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perUnit
        case flatFee
        case package
        case other(String)
    }
}

extension Chargebee.Estimate.NextInvoiceEstimate.LineItemDiscounts.DiscountType {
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

extension Chargebee.Estimate.NextInvoiceEstimate.LineItemDiscounts {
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

extension Chargebee.Estimate.NextInvoiceEstimate.LineItemTaxes.TaxJurisType {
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

extension Chargebee.Estimate.NextInvoiceEstimate.LineItemTaxes {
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

extension Chargebee.Estimate.NextInvoiceEstimate.LineItemAddresses.ValidationStatus {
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

extension Chargebee.Estimate.NextInvoiceEstimate.LineItemAddresses {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.Estimate.NextInvoiceEstimate.Discounts.EntityType {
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

extension Chargebee.Estimate.NextInvoiceEstimate.Discounts.DiscountType {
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

extension Chargebee.Estimate.NextInvoiceEstimate.Discounts {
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

extension Chargebee.Estimate.NextInvoiceEstimate.Discounts {
    public enum DiscountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentage
        case other(String)
    }
}

extension Chargebee.Estimate.NextInvoiceEstimate {
    public enum PriceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case taxExclusive
        case taxInclusive
        case other(String)
    }
}

extension Chargebee.Estimate.NextInvoiceEstimate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var dateFrom: Int64
        public var dateTo: Int64
        public var unitAmount: Int64
        public var isTaxed: Bool
        public var description: String
        public var entityType: Chargebee.Estimate.NextInvoiceEstimate.LineItems.EntityType
        public var id: String?
        public var subscriptionId: String?
        public var quantity: Int32?
        public var amount: Int64?
        public var pricingModel: Chargebee.Estimate.NextInvoiceEstimate.LineItems.PricingModel?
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
        public var taxExemptReason: Chargebee.Estimate.NextInvoiceEstimate.LineItems.TaxExemptReason?
        public var entityId: String?
        public var customerId: String?
        public var prorationMode: Chargebee.Estimate.NextInvoiceEstimate.LineItems.ProrationMode?

        public init(
            dateFrom: Int64,
            dateTo: Int64,
            unitAmount: Int64,
            isTaxed: Bool,
            description: String,
            entityType: Chargebee.Estimate.NextInvoiceEstimate.LineItems.EntityType,
            id: String? = nil,
            subscriptionId: String? = nil,
            quantity: Int32? = nil,
            amount: Int64? = nil,
            pricingModel: Chargebee.Estimate.NextInvoiceEstimate.LineItems.PricingModel? = nil,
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
            taxExemptReason: Chargebee.Estimate.NextInvoiceEstimate.LineItems.TaxExemptReason? = nil,
            entityId: String? = nil,
            customerId: String? = nil,
            prorationMode: Chargebee.Estimate.NextInvoiceEstimate.LineItems.ProrationMode? = nil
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

extension Chargebee.Estimate.NextInvoiceEstimate {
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
        public var pricingType: Chargebee.Estimate.NextInvoiceEstimate.LineItemTiers.PricingType?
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
            pricingType: Chargebee.Estimate.NextInvoiceEstimate.LineItemTiers.PricingType? = nil,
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

extension Chargebee.Estimate.NextInvoiceEstimate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemDiscounts: Hashable, Sendable, JSON.Coded {
        public var lineItemId: String
        public var discountType: Chargebee.Estimate.NextInvoiceEstimate.LineItemDiscounts.DiscountType
        public var discountAmount: Int64
        public var couponId: String?
        public var entityId: String?

        public init(lineItemId: String, discountType: Chargebee.Estimate.NextInvoiceEstimate.LineItemDiscounts.DiscountType, discountAmount: Int64, couponId: String? = nil, entityId: String? = nil) {
            self.lineItemId = lineItemId
            self.discountType = discountType
            self.discountAmount = discountAmount
            self.couponId = couponId
            self.entityId = entityId
        }
    }
}

extension Chargebee.Estimate.NextInvoiceEstimate {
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
        public var taxJurisType: Chargebee.Estimate.NextInvoiceEstimate.LineItemTaxes.TaxJurisType?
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
            taxJurisType: Chargebee.Estimate.NextInvoiceEstimate.LineItemTaxes.TaxJurisType? = nil,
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

extension Chargebee.Estimate.NextInvoiceEstimate {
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

extension Chargebee.Estimate.NextInvoiceEstimate {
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
        public var validationStatus: Chargebee.Estimate.NextInvoiceEstimate.LineItemAddresses.ValidationStatus?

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
            validationStatus: Chargebee.Estimate.NextInvoiceEstimate.LineItemAddresses.ValidationStatus? = nil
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

extension Chargebee.Estimate.NextInvoiceEstimate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var entityType: Chargebee.Estimate.NextInvoiceEstimate.Discounts.EntityType
        public var description: String?
        public var lineItemId: String?
        public var discountType: Chargebee.Estimate.NextInvoiceEstimate.Discounts.DiscountType?
        public var entityId: String?
        public var couponSetCode: String?

        public init(
            amount: Int64,
            entityType: Chargebee.Estimate.NextInvoiceEstimate.Discounts.EntityType,
            description: String? = nil,
            lineItemId: String? = nil,
            discountType: Chargebee.Estimate.NextInvoiceEstimate.Discounts.DiscountType? = nil,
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

extension Chargebee.Estimate.NextInvoiceEstimate {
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

extension Chargebee.Estimate.CreditNoteEstimates.TypeValue {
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

extension Chargebee.Estimate.CreditNoteEstimates.PriceType {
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

extension Chargebee.Estimate.CreditNoteEstimates.LineItems.PricingModel {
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

extension Chargebee.Estimate.CreditNoteEstimates.LineItems.EntityType {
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

extension Chargebee.Estimate.CreditNoteEstimates.LineItems.TaxExemptReason {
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

extension Chargebee.Estimate.CreditNoteEstimates.LineItems.ProrationMode {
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

extension Chargebee.Estimate.CreditNoteEstimates.LineItems {
    public enum PricingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flatFee
        case perUnit
        case tiered
        case volume
        case stairstep
        case other(String)
    }
}

extension Chargebee.Estimate.CreditNoteEstimates.LineItems {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adhoc
        case planItemPrice
        case addonItemPrice
        case chargeItemPrice
        case other(String)
    }
}

extension Chargebee.Estimate.CreditNoteEstimates.LineItems {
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

extension Chargebee.Estimate.CreditNoteEstimates.LineItems {
    public enum ProrationMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reset
        case delta
        case servicePeriodRevision
        case adjustedTerm
        case other(String)
    }
}

extension Chargebee.Estimate.CreditNoteEstimates.LineItemTiers.PricingType {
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

extension Chargebee.Estimate.CreditNoteEstimates.LineItemTiers {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perUnit
        case flatFee
        case package
        case other(String)
    }
}

extension Chargebee.Estimate.CreditNoteEstimates.LineItemDiscounts.DiscountType {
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

extension Chargebee.Estimate.CreditNoteEstimates.LineItemDiscounts {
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

extension Chargebee.Estimate.CreditNoteEstimates.LineItemTaxes.TaxJurisType {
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

extension Chargebee.Estimate.CreditNoteEstimates.LineItemTaxes {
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

extension Chargebee.Estimate.CreditNoteEstimates.Discounts.EntityType {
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

extension Chargebee.Estimate.CreditNoteEstimates.Discounts.DiscountType {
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

extension Chargebee.Estimate.CreditNoteEstimates.Discounts {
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

extension Chargebee.Estimate.CreditNoteEstimates.Discounts {
    public enum DiscountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentage
        case other(String)
    }
}

extension Chargebee.Estimate.CreditNoteEstimates {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adjustment
        case refundable
        case store
        case other(String)
    }
}

extension Chargebee.Estimate.CreditNoteEstimates {
    public enum PriceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case taxExclusive
        case taxInclusive
        case other(String)
    }
}

extension Chargebee.Estimate.CreditNoteEstimates {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var dateFrom: Int64
        public var dateTo: Int64
        public var unitAmount: Int64
        public var isTaxed: Bool
        public var description: String
        public var entityType: Chargebee.Estimate.CreditNoteEstimates.LineItems.EntityType
        public var id: String?
        public var subscriptionId: String?
        public var quantity: Int32?
        public var amount: Int64?
        public var pricingModel: Chargebee.Estimate.CreditNoteEstimates.LineItems.PricingModel?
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
        public var taxExemptReason: Chargebee.Estimate.CreditNoteEstimates.LineItems.TaxExemptReason?
        public var entityId: String?
        public var customerId: String?
        public var prorationMode: Chargebee.Estimate.CreditNoteEstimates.LineItems.ProrationMode?

        public init(
            dateFrom: Int64,
            dateTo: Int64,
            unitAmount: Int64,
            isTaxed: Bool,
            description: String,
            entityType: Chargebee.Estimate.CreditNoteEstimates.LineItems.EntityType,
            id: String? = nil,
            subscriptionId: String? = nil,
            quantity: Int32? = nil,
            amount: Int64? = nil,
            pricingModel: Chargebee.Estimate.CreditNoteEstimates.LineItems.PricingModel? = nil,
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
            taxExemptReason: Chargebee.Estimate.CreditNoteEstimates.LineItems.TaxExemptReason? = nil,
            entityId: String? = nil,
            customerId: String? = nil,
            prorationMode: Chargebee.Estimate.CreditNoteEstimates.LineItems.ProrationMode? = nil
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

extension Chargebee.Estimate.CreditNoteEstimates {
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
        public var pricingType: Chargebee.Estimate.CreditNoteEstimates.LineItemTiers.PricingType?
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
            pricingType: Chargebee.Estimate.CreditNoteEstimates.LineItemTiers.PricingType? = nil,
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

extension Chargebee.Estimate.CreditNoteEstimates {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemDiscounts: Hashable, Sendable, JSON.Coded {
        public var lineItemId: String
        public var discountType: Chargebee.Estimate.CreditNoteEstimates.LineItemDiscounts.DiscountType
        public var discountAmount: Int64
        public var couponId: String?
        public var entityId: String?

        public init(lineItemId: String, discountType: Chargebee.Estimate.CreditNoteEstimates.LineItemDiscounts.DiscountType, discountAmount: Int64, couponId: String? = nil, entityId: String? = nil) {
            self.lineItemId = lineItemId
            self.discountType = discountType
            self.discountAmount = discountAmount
            self.couponId = couponId
            self.entityId = entityId
        }
    }
}

extension Chargebee.Estimate.CreditNoteEstimates {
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
        public var taxJurisType: Chargebee.Estimate.CreditNoteEstimates.LineItemTaxes.TaxJurisType?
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
            taxJurisType: Chargebee.Estimate.CreditNoteEstimates.LineItemTaxes.TaxJurisType? = nil,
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

extension Chargebee.Estimate.CreditNoteEstimates {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var entityType: Chargebee.Estimate.CreditNoteEstimates.Discounts.EntityType
        public var description: String?
        public var lineItemId: String?
        public var discountType: Chargebee.Estimate.CreditNoteEstimates.Discounts.DiscountType?
        public var entityId: String?
        public var couponSetCode: String?

        public init(
            amount: Int64,
            entityType: Chargebee.Estimate.CreditNoteEstimates.Discounts.EntityType,
            description: String? = nil,
            lineItemId: String? = nil,
            discountType: Chargebee.Estimate.CreditNoteEstimates.Discounts.DiscountType? = nil,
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

extension Chargebee.Estimate.CreditNoteEstimates {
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

extension Chargebee.Estimate.UnbilledChargeEstimates.PricingModel {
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

extension Chargebee.Estimate.UnbilledChargeEstimates.EntityType {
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

extension Chargebee.Estimate.UnbilledChargeEstimates.Tiers.PricingType {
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

extension Chargebee.Estimate.UnbilledChargeEstimates.Tiers {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perUnit
        case flatFee
        case package
        case other(String)
    }
}

extension Chargebee.Estimate.UnbilledChargeEstimates {
    public enum PricingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flatFee
        case perUnit
        case tiered
        case volume
        case stairstep
        case other(String)
    }
}

extension Chargebee.Estimate.UnbilledChargeEstimates {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adhoc
        case planItemPrice
        case addonItemPrice
        case chargeItemPrice
        case other(String)
    }
}

extension Chargebee.Estimate.UnbilledChargeEstimates {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tiers: Hashable, Sendable, JSON.Coded {
        public var startingUnit: Int32
        public var quantityUsed: Int32
        public var unitAmount: Int64
        public var lineItemId: String?
        public var endingUnit: Int32?
        public var startingUnitInDecimal: String?
        public var endingUnitInDecimal: String?
        public var quantityUsedInDecimal: String?
        public var unitAmountInDecimal: String?
        public var pricingType: Chargebee.Estimate.UnbilledChargeEstimates.Tiers.PricingType?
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
            pricingType: Chargebee.Estimate.UnbilledChargeEstimates.Tiers.PricingType? = nil,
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

extension Chargebee.Estimate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionEstimate: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String
        public var id: String?
        public var status: Chargebee.Estimate.SubscriptionEstimate.Status?
        public var trialEndAction: Chargebee.Estimate.SubscriptionEstimate.TrialEndAction?
        public var nextBillingAt: Int64?
        public var pauseDate: Int64?
        public var resumeDate: Int64?
        public var shippingAddress: Chargebee.Estimate.SubscriptionEstimate.ShippingAddress?
        public var contractTerm: Chargebee.Estimate.SubscriptionEstimate.ContractTerm?

        public init(
            currencyCode: String,
            id: String? = nil,
            status: Chargebee.Estimate.SubscriptionEstimate.Status? = nil,
            trialEndAction: Chargebee.Estimate.SubscriptionEstimate.TrialEndAction? = nil,
            nextBillingAt: Int64? = nil,
            pauseDate: Int64? = nil,
            resumeDate: Int64? = nil,
            shippingAddress: Chargebee.Estimate.SubscriptionEstimate.ShippingAddress? = nil,
            contractTerm: Chargebee.Estimate.SubscriptionEstimate.ContractTerm? = nil
        ) {
            self.currencyCode = currencyCode
            self.id = id
            self.status = status
            self.trialEndAction = trialEndAction
            self.nextBillingAt = nextBillingAt
            self.pauseDate = pauseDate
            self.resumeDate = resumeDate
            self.shippingAddress = shippingAddress
            self.contractTerm = contractTerm
        }
    }
}

extension Chargebee.Estimate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionEstimates: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String
        public var id: String?
        public var status: Chargebee.Estimate.SubscriptionEstimates.Status?
        public var trialEndAction: Chargebee.Estimate.SubscriptionEstimates.TrialEndAction?
        public var nextBillingAt: Int64?
        public var pauseDate: Int64?
        public var resumeDate: Int64?
        public var shippingAddress: Chargebee.Estimate.SubscriptionEstimates.ShippingAddress?
        public var contractTerm: Chargebee.Estimate.SubscriptionEstimates.ContractTerm?

        public init(
            currencyCode: String,
            id: String? = nil,
            status: Chargebee.Estimate.SubscriptionEstimates.Status? = nil,
            trialEndAction: Chargebee.Estimate.SubscriptionEstimates.TrialEndAction? = nil,
            nextBillingAt: Int64? = nil,
            pauseDate: Int64? = nil,
            resumeDate: Int64? = nil,
            shippingAddress: Chargebee.Estimate.SubscriptionEstimates.ShippingAddress? = nil,
            contractTerm: Chargebee.Estimate.SubscriptionEstimates.ContractTerm? = nil
        ) {
            self.currencyCode = currencyCode
            self.id = id
            self.status = status
            self.trialEndAction = trialEndAction
            self.nextBillingAt = nextBillingAt
            self.pauseDate = pauseDate
            self.resumeDate = resumeDate
            self.shippingAddress = shippingAddress
            self.contractTerm = contractTerm
        }
    }
}

extension Chargebee.Estimate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceEstimate: Hashable, Sendable, JSON.Coded {
        public var recurring: Bool
        public var priceType: Chargebee.Estimate.InvoiceEstimate.PriceType
        public var currencyCode: String
        public var subTotal: Int64
        public var total: Int64?
        public var creditsApplied: Int64?
        public var amountPaid: Int64?
        public var amountDue: Int64?
        public var lineItems: [Chargebee.Estimate.InvoiceEstimate.LineItems]?
        public var lineItemTiers: [Chargebee.Estimate.InvoiceEstimate.LineItemTiers]?
        public var lineItemDiscounts: [Chargebee.Estimate.InvoiceEstimate.LineItemDiscounts]?
        public var lineItemTaxes: [Chargebee.Estimate.InvoiceEstimate.LineItemTaxes]?
        public var lineItemCredits: [Chargebee.Estimate.InvoiceEstimate.LineItemCredits]?
        public var lineItemAddresses: [Chargebee.Estimate.InvoiceEstimate.LineItemAddresses]?
        public var discounts: [Chargebee.Estimate.InvoiceEstimate.Discounts]?
        public var taxes: [Chargebee.Estimate.InvoiceEstimate.Taxes]?
        public var roundOffAmount: Int64?
        public var customerId: String?

        public init(
            recurring: Bool,
            priceType: Chargebee.Estimate.InvoiceEstimate.PriceType,
            currencyCode: String,
            subTotal: Int64,
            total: Int64? = nil,
            creditsApplied: Int64? = nil,
            amountPaid: Int64? = nil,
            amountDue: Int64? = nil,
            lineItems: [Chargebee.Estimate.InvoiceEstimate.LineItems]? = nil,
            lineItemTiers: [Chargebee.Estimate.InvoiceEstimate.LineItemTiers]? = nil,
            lineItemDiscounts: [Chargebee.Estimate.InvoiceEstimate.LineItemDiscounts]? = nil,
            lineItemTaxes: [Chargebee.Estimate.InvoiceEstimate.LineItemTaxes]? = nil,
            lineItemCredits: [Chargebee.Estimate.InvoiceEstimate.LineItemCredits]? = nil,
            lineItemAddresses: [Chargebee.Estimate.InvoiceEstimate.LineItemAddresses]? = nil,
            discounts: [Chargebee.Estimate.InvoiceEstimate.Discounts]? = nil,
            taxes: [Chargebee.Estimate.InvoiceEstimate.Taxes]? = nil,
            roundOffAmount: Int64? = nil,
            customerId: String? = nil
        ) {
            self.recurring = recurring
            self.priceType = priceType
            self.currencyCode = currencyCode
            self.subTotal = subTotal
            self.total = total
            self.creditsApplied = creditsApplied
            self.amountPaid = amountPaid
            self.amountDue = amountDue
            self.lineItems = lineItems
            self.lineItemTiers = lineItemTiers
            self.lineItemDiscounts = lineItemDiscounts
            self.lineItemTaxes = lineItemTaxes
            self.lineItemCredits = lineItemCredits
            self.lineItemAddresses = lineItemAddresses
            self.discounts = discounts
            self.taxes = taxes
            self.roundOffAmount = roundOffAmount
            self.customerId = customerId
        }
    }
}

extension Chargebee.Estimate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceEstimates: Hashable, Sendable, JSON.Coded {
        public var recurring: Bool
        public var priceType: Chargebee.Estimate.InvoiceEstimates.PriceType
        public var currencyCode: String
        public var subTotal: Int64
        public var total: Int64?
        public var creditsApplied: Int64?
        public var amountPaid: Int64?
        public var amountDue: Int64?
        public var lineItems: [Chargebee.Estimate.InvoiceEstimates.LineItems]?
        public var lineItemTiers: [Chargebee.Estimate.InvoiceEstimates.LineItemTiers]?
        public var lineItemDiscounts: [Chargebee.Estimate.InvoiceEstimates.LineItemDiscounts]?
        public var lineItemTaxes: [Chargebee.Estimate.InvoiceEstimates.LineItemTaxes]?
        public var lineItemCredits: [Chargebee.Estimate.InvoiceEstimates.LineItemCredits]?
        public var lineItemAddresses: [Chargebee.Estimate.InvoiceEstimates.LineItemAddresses]?
        public var discounts: [Chargebee.Estimate.InvoiceEstimates.Discounts]?
        public var taxes: [Chargebee.Estimate.InvoiceEstimates.Taxes]?
        public var roundOffAmount: Int64?
        public var customerId: String?

        public init(
            recurring: Bool,
            priceType: Chargebee.Estimate.InvoiceEstimates.PriceType,
            currencyCode: String,
            subTotal: Int64,
            total: Int64? = nil,
            creditsApplied: Int64? = nil,
            amountPaid: Int64? = nil,
            amountDue: Int64? = nil,
            lineItems: [Chargebee.Estimate.InvoiceEstimates.LineItems]? = nil,
            lineItemTiers: [Chargebee.Estimate.InvoiceEstimates.LineItemTiers]? = nil,
            lineItemDiscounts: [Chargebee.Estimate.InvoiceEstimates.LineItemDiscounts]? = nil,
            lineItemTaxes: [Chargebee.Estimate.InvoiceEstimates.LineItemTaxes]? = nil,
            lineItemCredits: [Chargebee.Estimate.InvoiceEstimates.LineItemCredits]? = nil,
            lineItemAddresses: [Chargebee.Estimate.InvoiceEstimates.LineItemAddresses]? = nil,
            discounts: [Chargebee.Estimate.InvoiceEstimates.Discounts]? = nil,
            taxes: [Chargebee.Estimate.InvoiceEstimates.Taxes]? = nil,
            roundOffAmount: Int64? = nil,
            customerId: String? = nil
        ) {
            self.recurring = recurring
            self.priceType = priceType
            self.currencyCode = currencyCode
            self.subTotal = subTotal
            self.total = total
            self.creditsApplied = creditsApplied
            self.amountPaid = amountPaid
            self.amountDue = amountDue
            self.lineItems = lineItems
            self.lineItemTiers = lineItemTiers
            self.lineItemDiscounts = lineItemDiscounts
            self.lineItemTaxes = lineItemTaxes
            self.lineItemCredits = lineItemCredits
            self.lineItemAddresses = lineItemAddresses
            self.discounts = discounts
            self.taxes = taxes
            self.roundOffAmount = roundOffAmount
            self.customerId = customerId
        }
    }
}

extension Chargebee.Estimate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentScheduleEstimates: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var schemeId: String
        public let entityType: Chargebee.Estimate.PaymentScheduleEstimates.EntityType
        public var amount: Int64
        public var entityId: String?
        public var currencyCode: String?
        public var scheduleEntries: [Chargebee.Estimate.PaymentScheduleEstimates.ScheduleEntries]?

        public init(
            id: String,
            schemeId: String,
            amount: Int64,
            entityId: String? = nil,
            currencyCode: String? = nil,
            scheduleEntries: [Chargebee.Estimate.PaymentScheduleEstimates.ScheduleEntries]? = nil
        ) {
            self.id = id
            self.schemeId = schemeId
            self.amount = amount
            self.entityId = entityId
            self.currencyCode = currencyCode
            self.scheduleEntries = scheduleEntries
            self.entityType = .invoice
        }

        private init(
            id: String,
            schemeId: String,
            entityType: Chargebee.Estimate.PaymentScheduleEstimates.EntityType,
            amount: Int64,
            entityId: String?,
            currencyCode: String?,
            scheduleEntries: [Chargebee.Estimate.PaymentScheduleEstimates.ScheduleEntries]?
        ) {
            self.id = id
            self.schemeId = schemeId
            self.entityType = entityType
            self.amount = amount
            self.entityId = entityId
            self.currencyCode = currencyCode
            self.scheduleEntries = scheduleEntries
        }
    }
}

extension Chargebee.Estimate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NextInvoiceEstimate: Hashable, Sendable, JSON.Coded {
        public var recurring: Bool
        public var priceType: Chargebee.Estimate.NextInvoiceEstimate.PriceType
        public var currencyCode: String
        public var subTotal: Int64
        public var total: Int64?
        public var creditsApplied: Int64?
        public var amountPaid: Int64?
        public var amountDue: Int64?
        public var lineItems: [Chargebee.Estimate.NextInvoiceEstimate.LineItems]?
        public var lineItemTiers: [Chargebee.Estimate.NextInvoiceEstimate.LineItemTiers]?
        public var lineItemDiscounts: [Chargebee.Estimate.NextInvoiceEstimate.LineItemDiscounts]?
        public var lineItemTaxes: [Chargebee.Estimate.NextInvoiceEstimate.LineItemTaxes]?
        public var lineItemCredits: [Chargebee.Estimate.NextInvoiceEstimate.LineItemCredits]?
        public var lineItemAddresses: [Chargebee.Estimate.NextInvoiceEstimate.LineItemAddresses]?
        public var discounts: [Chargebee.Estimate.NextInvoiceEstimate.Discounts]?
        public var taxes: [Chargebee.Estimate.NextInvoiceEstimate.Taxes]?
        public var roundOffAmount: Int64?
        public var customerId: String?

        public init(
            recurring: Bool,
            priceType: Chargebee.Estimate.NextInvoiceEstimate.PriceType,
            currencyCode: String,
            subTotal: Int64,
            total: Int64? = nil,
            creditsApplied: Int64? = nil,
            amountPaid: Int64? = nil,
            amountDue: Int64? = nil,
            lineItems: [Chargebee.Estimate.NextInvoiceEstimate.LineItems]? = nil,
            lineItemTiers: [Chargebee.Estimate.NextInvoiceEstimate.LineItemTiers]? = nil,
            lineItemDiscounts: [Chargebee.Estimate.NextInvoiceEstimate.LineItemDiscounts]? = nil,
            lineItemTaxes: [Chargebee.Estimate.NextInvoiceEstimate.LineItemTaxes]? = nil,
            lineItemCredits: [Chargebee.Estimate.NextInvoiceEstimate.LineItemCredits]? = nil,
            lineItemAddresses: [Chargebee.Estimate.NextInvoiceEstimate.LineItemAddresses]? = nil,
            discounts: [Chargebee.Estimate.NextInvoiceEstimate.Discounts]? = nil,
            taxes: [Chargebee.Estimate.NextInvoiceEstimate.Taxes]? = nil,
            roundOffAmount: Int64? = nil,
            customerId: String? = nil
        ) {
            self.recurring = recurring
            self.priceType = priceType
            self.currencyCode = currencyCode
            self.subTotal = subTotal
            self.total = total
            self.creditsApplied = creditsApplied
            self.amountPaid = amountPaid
            self.amountDue = amountDue
            self.lineItems = lineItems
            self.lineItemTiers = lineItemTiers
            self.lineItemDiscounts = lineItemDiscounts
            self.lineItemTaxes = lineItemTaxes
            self.lineItemCredits = lineItemCredits
            self.lineItemAddresses = lineItemAddresses
            self.discounts = discounts
            self.taxes = taxes
            self.roundOffAmount = roundOffAmount
            self.customerId = customerId
        }
    }
}

extension Chargebee.Estimate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditNoteEstimates: Hashable, Sendable, JSON.Coded {
        public var referenceInvoiceId: String
        public var type: Chargebee.Estimate.CreditNoteEstimates.TypeValue
        public var priceType: Chargebee.Estimate.CreditNoteEstimates.PriceType
        public var currencyCode: String
        public var subTotal: Int64
        public var total: Int64
        public var amountAllocated: Int64
        public var amountAvailable: Int64
        public var lineItems: [Chargebee.Estimate.CreditNoteEstimates.LineItems]?
        public var lineItemTiers: [Chargebee.Estimate.CreditNoteEstimates.LineItemTiers]?
        public var lineItemDiscounts: [Chargebee.Estimate.CreditNoteEstimates.LineItemDiscounts]?
        public var lineItemTaxes: [Chargebee.Estimate.CreditNoteEstimates.LineItemTaxes]?
        public var discounts: [Chargebee.Estimate.CreditNoteEstimates.Discounts]?
        public var taxes: [Chargebee.Estimate.CreditNoteEstimates.Taxes]?
        public var roundOffAmount: Int64?
        public var customerId: String?

        public init(
            referenceInvoiceId: String,
            type: Chargebee.Estimate.CreditNoteEstimates.TypeValue,
            priceType: Chargebee.Estimate.CreditNoteEstimates.PriceType,
            currencyCode: String,
            subTotal: Int64,
            total: Int64,
            amountAllocated: Int64,
            amountAvailable: Int64,
            lineItems: [Chargebee.Estimate.CreditNoteEstimates.LineItems]? = nil,
            lineItemTiers: [Chargebee.Estimate.CreditNoteEstimates.LineItemTiers]? = nil,
            lineItemDiscounts: [Chargebee.Estimate.CreditNoteEstimates.LineItemDiscounts]? = nil,
            lineItemTaxes: [Chargebee.Estimate.CreditNoteEstimates.LineItemTaxes]? = nil,
            discounts: [Chargebee.Estimate.CreditNoteEstimates.Discounts]? = nil,
            taxes: [Chargebee.Estimate.CreditNoteEstimates.Taxes]? = nil,
            roundOffAmount: Int64? = nil,
            customerId: String? = nil
        ) {
            self.referenceInvoiceId = referenceInvoiceId
            self.type = type
            self.priceType = priceType
            self.currencyCode = currencyCode
            self.subTotal = subTotal
            self.total = total
            self.amountAllocated = amountAllocated
            self.amountAvailable = amountAvailable
            self.lineItems = lineItems
            self.lineItemTiers = lineItemTiers
            self.lineItemDiscounts = lineItemDiscounts
            self.lineItemTaxes = lineItemTaxes
            self.discounts = discounts
            self.taxes = taxes
            self.roundOffAmount = roundOffAmount
            self.customerId = customerId
        }
    }
}

extension Chargebee.Estimate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnbilledChargeEstimates: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String
        public var entityType: Chargebee.Estimate.UnbilledChargeEstimates.EntityType
        public var isVoided: Bool
        public var updatedAt: Int64
        public var deleted: Bool
        public var id: String?
        public var customerId: String?
        public var subscriptionId: String?
        public var dateFrom: Int64?
        public var dateTo: Int64?
        public var unitAmount: Int64?
        public var pricingModel: Chargebee.Estimate.UnbilledChargeEstimates.PricingModel?
        public var quantity: Int32?
        public var amount: Int64?
        public var discountAmount: Int64?
        public var description: String?
        public var entityId: String?
        public var voidedAt: Int64?
        public var unitAmountInDecimal: String?
        public var quantityInDecimal: String?
        public var amountInDecimal: String?
        public var createdAt: Int64?
        public var tiers: [Chargebee.Estimate.UnbilledChargeEstimates.Tiers]?
        public var isAdvanceCharge: Bool?
        public var businessEntityId: String?

        public init(
            currencyCode: String,
            entityType: Chargebee.Estimate.UnbilledChargeEstimates.EntityType,
            isVoided: Bool,
            updatedAt: Int64,
            deleted: Bool,
            id: String? = nil,
            customerId: String? = nil,
            subscriptionId: String? = nil,
            dateFrom: Int64? = nil,
            dateTo: Int64? = nil,
            unitAmount: Int64? = nil,
            pricingModel: Chargebee.Estimate.UnbilledChargeEstimates.PricingModel? = nil,
            quantity: Int32? = nil,
            amount: Int64? = nil,
            discountAmount: Int64? = nil,
            description: String? = nil,
            entityId: String? = nil,
            voidedAt: Int64? = nil,
            unitAmountInDecimal: String? = nil,
            quantityInDecimal: String? = nil,
            amountInDecimal: String? = nil,
            createdAt: Int64? = nil,
            tiers: [Chargebee.Estimate.UnbilledChargeEstimates.Tiers]? = nil,
            isAdvanceCharge: Bool? = nil,
            businessEntityId: String? = nil
        ) {
            self.currencyCode = currencyCode
            self.entityType = entityType
            self.isVoided = isVoided
            self.updatedAt = updatedAt
            self.deleted = deleted
            self.id = id
            self.customerId = customerId
            self.subscriptionId = subscriptionId
            self.dateFrom = dateFrom
            self.dateTo = dateTo
            self.unitAmount = unitAmount
            self.pricingModel = pricingModel
            self.quantity = quantity
            self.amount = amount
            self.discountAmount = discountAmount
            self.description = description
            self.entityId = entityId
            self.voidedAt = voidedAt
            self.unitAmountInDecimal = unitAmountInDecimal
            self.quantityInDecimal = quantityInDecimal
            self.amountInDecimal = amountInDecimal
            self.createdAt = createdAt
            self.tiers = tiers
            self.isAdvanceCharge = isAdvanceCharge
            self.businessEntityId = businessEntityId
        }
    }
}
