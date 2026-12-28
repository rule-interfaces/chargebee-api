public import Chargebee_Types_1
public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SalesOrder: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: Int32
        public var createdAt: Int64
        public var effectiveDate: Int64
        public var customerId: String
        public var subscriptionId: String
        public var currencyCode: String
        public var status: Chargebee.SalesOrder.Status
        public var deleted: Bool
        public var renewedFromOrderId: String?
        public var updatedAt: Int64?
        public var poNumber: String?
        public var metaData: String?
        public var quoteId: String?
        public var endDate: Int64?
        public var businessEntityId: String?
        public var subscriptionIds: [String]?
        public var lineItems: [Chargebee.SalesOrder.LineItems]?
        public var billingAddresses: [Chargebee.SalesOrder.BillingAddresses]?
        public var discounts: [Chargebee.SalesOrder.Discounts]?
        public var shippingAddresses: [Chargebee.SalesOrder.ShippingAddresses]?
        public var lineItemTiers: [Chargebee.SalesOrder.LineItemTiers]?
        public var paymentConfiguration: Chargebee.SalesOrder.PaymentConfiguration?
        public var billingConfiguration: Chargebee.SalesOrder.BillingConfiguration?
        public var renewalTerm: Chargebee.SalesOrder.RenewalTerm?
        public var creditLines: [Chargebee.SalesOrder.CreditLines]?
        public var entitlementOverrides: [Chargebee.SalesOrder.EntitlementOverrides]?

        public init(
            id: String,
            version: Int32,
            createdAt: Int64,
            effectiveDate: Int64,
            customerId: String,
            subscriptionId: String,
            currencyCode: String,
            status: Chargebee.SalesOrder.Status,
            deleted: Bool,
            renewedFromOrderId: String? = nil,
            updatedAt: Int64? = nil,
            poNumber: String? = nil,
            metaData: String? = nil,
            quoteId: String? = nil,
            endDate: Int64? = nil,
            businessEntityId: String? = nil,
            subscriptionIds: [String]? = nil,
            lineItems: [Chargebee.SalesOrder.LineItems]? = nil,
            billingAddresses: [Chargebee.SalesOrder.BillingAddresses]? = nil,
            discounts: [Chargebee.SalesOrder.Discounts]? = nil,
            shippingAddresses: [Chargebee.SalesOrder.ShippingAddresses]? = nil,
            lineItemTiers: [Chargebee.SalesOrder.LineItemTiers]? = nil,
            paymentConfiguration: Chargebee.SalesOrder.PaymentConfiguration? = nil,
            billingConfiguration: Chargebee.SalesOrder.BillingConfiguration? = nil,
            renewalTerm: Chargebee.SalesOrder.RenewalTerm? = nil,
            creditLines: [Chargebee.SalesOrder.CreditLines]? = nil,
            entitlementOverrides: [Chargebee.SalesOrder.EntitlementOverrides]? = nil
        ) {
            self.id = id
            self.version = version
            self.createdAt = createdAt
            self.effectiveDate = effectiveDate
            self.customerId = customerId
            self.subscriptionId = subscriptionId
            self.currencyCode = currencyCode
            self.status = status
            self.deleted = deleted
            self.renewedFromOrderId = renewedFromOrderId
            self.updatedAt = updatedAt
            self.poNumber = poNumber
            self.metaData = metaData
            self.quoteId = quoteId
            self.endDate = endDate
            self.businessEntityId = businessEntityId
            self.subscriptionIds = subscriptionIds
            self.lineItems = lineItems
            self.billingAddresses = billingAddresses
            self.discounts = discounts
            self.shippingAddresses = shippingAddresses
            self.lineItemTiers = lineItemTiers
            self.paymentConfiguration = paymentConfiguration
            self.billingConfiguration = billingConfiguration
            self.renewalTerm = renewalTerm
            self.creditLines = creditLines
            self.entitlementOverrides = entitlementOverrides
        }
    }
}

extension Chargebee.SalesOrder.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Chargebee.SalesOrder.LineItems.BillingPeriodUnit {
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

extension Chargebee.SalesOrder.LineItems.ChargeOnEvent {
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

extension Chargebee.SalesOrder.LineItems.BillingType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "recurring": .recurring
            case "one_time": .oneTime
            case "event_based": .eventBased
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .recurring: "recurring"
        case .oneTime: "one_time"
        case .eventBased: "event_based"
        case .other(let value): value
        }
    }
}

extension Chargebee.SalesOrder.LineItems.FreePeriodUnit {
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

extension Chargebee.SalesOrder.LineItems {
    public enum BillingPeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension Chargebee.SalesOrder.LineItems {
    public enum ChargeOnEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscriptionCreation
        case subscriptionTrialStart
        case planActivation
        case subscriptionActivation
        case contractTermination
        case other(String)
    }
}

extension Chargebee.SalesOrder.LineItems {
    public enum BillingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recurring
        case oneTime
        case eventBased
        case other(String)
    }
}

extension Chargebee.SalesOrder.LineItems {
    public enum FreePeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension Chargebee.SalesOrder.BillingAddresses.ValidationStatus {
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

extension Chargebee.SalesOrder.BillingAddresses {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.SalesOrder.Discounts.TypeValue {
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

extension Chargebee.SalesOrder.Discounts.ApplyOn {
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

extension Chargebee.SalesOrder.Discounts.DurationType {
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

extension Chargebee.SalesOrder.Discounts.PeriodUnit {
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

extension Chargebee.SalesOrder.Discounts {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentage
        case offerQuantity
        case other(String)
    }
}

extension Chargebee.SalesOrder.Discounts {
    public enum ApplyOn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoiceAmount
        case specificItemPrice
        case other(String)
    }
}

extension Chargebee.SalesOrder.Discounts {
    public enum DurationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneTime
        case forever
        case limitedPeriod
        case other(String)
    }
}

extension Chargebee.SalesOrder.Discounts {
    public enum PeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension Chargebee.SalesOrder.ShippingAddresses.ValidationStatus {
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

extension Chargebee.SalesOrder.ShippingAddresses {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notValidated
        case valid
        case partiallyValid
        case invalid
        case other(String)
    }
}

extension Chargebee.SalesOrder.LineItemTiers.PricingType {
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

extension Chargebee.SalesOrder.LineItemTiers {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perUnit
        case flatFee
        case package
        case other(String)
    }
}

extension Chargebee.SalesOrder.PaymentConfiguration.AutoCollection {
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

extension Chargebee.SalesOrder.PaymentConfiguration.OfflinePaymentMethod {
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

extension Chargebee.SalesOrder.PaymentConfiguration {
    public enum AutoCollection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Chargebee.SalesOrder.PaymentConfiguration {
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

extension Chargebee.SalesOrder.BillingConfiguration.BillingAlignmentMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "immediate": .immediate
            case "delayed": .delayed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .immediate: "immediate"
        case .delayed: "delayed"
        case .other(let value): value
        }
    }
}

extension Chargebee.SalesOrder.BillingConfiguration {
    public enum BillingAlignmentMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case delayed
        case other(String)
    }
}

extension Chargebee.SalesOrder.RenewalTerm.EndOfTermAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "renew": .renew
            case "cancel": .cancel
            case "evergreen": .evergreen
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .renew: "renew"
        case .cancel: "cancel"
        case .evergreen: "evergreen"
        case .other(let value): value
        }
    }
}

extension Chargebee.SalesOrder.RenewalTerm {
    public enum EndOfTermAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case renew
        case cancel
        case evergreen
        case other(String)
    }
}

extension Chargebee.SalesOrder.EntitlementOverrides.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "item_price": .itemPrice
            case "subscription": .subscription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .itemPrice: "item_price"
        case .subscription: "subscription"
        case .other(let value): value
        }
    }
}

extension Chargebee.SalesOrder.EntitlementOverrides {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case itemPrice
        case subscription
        case other(String)
    }
}

extension Chargebee.SalesOrder {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case completed
        case other(String)
    }
}

extension Chargebee.SalesOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItems: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var itemPriceId: String
        public var quantity: String
        public var unitPrice: String
        public var billingType: Chargebee.SalesOrder.LineItems.BillingType
        public var startDate: Int64
        public var associationId: String?
        public var name: String?
        public var billableUnitPrice: String?
        public var billableQuantity: String?
        public var billableAmount: String?
        public var billingPeriod: Int32?
        public var billingPeriodUnit: Chargebee.SalesOrder.LineItems.BillingPeriodUnit?
        public var servicePeriodDays: Int32?
        public var chargeOnEvent: Chargebee.SalesOrder.LineItems.ChargeOnEvent?
        public var chargeOnce: Bool?
        public var billingCycles: Int32?
        public var endDate: Int64?
        public var trialEnd: Int64?
        public var freePeriod: Int32?
        public var freePeriodUnit: Chargebee.SalesOrder.LineItems.FreePeriodUnit?

        public init(
            id: String,
            itemPriceId: String,
            quantity: String,
            unitPrice: String,
            billingType: Chargebee.SalesOrder.LineItems.BillingType,
            startDate: Int64,
            associationId: String? = nil,
            name: String? = nil,
            billableUnitPrice: String? = nil,
            billableQuantity: String? = nil,
            billableAmount: String? = nil,
            billingPeriod: Int32? = nil,
            billingPeriodUnit: Chargebee.SalesOrder.LineItems.BillingPeriodUnit? = nil,
            servicePeriodDays: Int32? = nil,
            chargeOnEvent: Chargebee.SalesOrder.LineItems.ChargeOnEvent? = nil,
            chargeOnce: Bool? = nil,
            billingCycles: Int32? = nil,
            endDate: Int64? = nil,
            trialEnd: Int64? = nil,
            freePeriod: Int32? = nil,
            freePeriodUnit: Chargebee.SalesOrder.LineItems.FreePeriodUnit? = nil
        ) {
            self.id = id
            self.itemPriceId = itemPriceId
            self.quantity = quantity
            self.unitPrice = unitPrice
            self.billingType = billingType
            self.startDate = startDate
            self.associationId = associationId
            self.name = name
            self.billableUnitPrice = billableUnitPrice
            self.billableQuantity = billableQuantity
            self.billableAmount = billableAmount
            self.billingPeriod = billingPeriod
            self.billingPeriodUnit = billingPeriodUnit
            self.servicePeriodDays = servicePeriodDays
            self.chargeOnEvent = chargeOnEvent
            self.chargeOnce = chargeOnce
            self.billingCycles = billingCycles
            self.endDate = endDate
            self.trialEnd = trialEnd
            self.freePeriod = freePeriod
            self.freePeriodUnit = freePeriodUnit
        }
    }
}

extension Chargebee.SalesOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingAddresses: Hashable, Sendable, JSON.Coded {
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
        public var validationStatus: Chargebee.SalesOrder.BillingAddresses.ValidationStatus?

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
            validationStatus: Chargebee.SalesOrder.BillingAddresses.ValidationStatus? = nil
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

extension Chargebee.SalesOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Chargebee.SalesOrder.Discounts.TypeValue
        public var applyOn: Chargebee.SalesOrder.Discounts.ApplyOn
        public var durationType: Chargebee.SalesOrder.Discounts.DurationType
        public var startDate: Int64
        public var invoiceName: String?
        public var percentage: Double?
        public var amount: String?
        public var couponId: String?
        public var period: Int32?
        public var periodUnit: Chargebee.SalesOrder.Discounts.PeriodUnit?
        public var itemPriceId: String?
        public var endDate: Int64?
        public var applyTill: Int64?

        public init(
            id: String,
            type: Chargebee.SalesOrder.Discounts.TypeValue,
            applyOn: Chargebee.SalesOrder.Discounts.ApplyOn,
            durationType: Chargebee.SalesOrder.Discounts.DurationType,
            startDate: Int64,
            invoiceName: String? = nil,
            percentage: Double? = nil,
            amount: String? = nil,
            couponId: String? = nil,
            period: Int32? = nil,
            periodUnit: Chargebee.SalesOrder.Discounts.PeriodUnit? = nil,
            itemPriceId: String? = nil,
            endDate: Int64? = nil,
            applyTill: Int64? = nil
        ) {
            self.id = id
            self.type = type
            self.applyOn = applyOn
            self.durationType = durationType
            self.startDate = startDate
            self.invoiceName = invoiceName
            self.percentage = percentage
            self.amount = amount
            self.couponId = couponId
            self.period = period
            self.periodUnit = periodUnit
            self.itemPriceId = itemPriceId
            self.endDate = endDate
            self.applyTill = applyTill
        }
    }
}

extension Chargebee.SalesOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingAddresses: Hashable, Sendable, JSON.Coded {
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
        public var validationStatus: Chargebee.SalesOrder.ShippingAddresses.ValidationStatus?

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
            validationStatus: Chargebee.SalesOrder.ShippingAddresses.ValidationStatus? = nil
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

extension Chargebee.SalesOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LineItemTiers: Hashable, Sendable, JSON.Coded {
        public var startingUnit: String
        public var price: String
        public var endingUnit: String?
        public var pricingType: Chargebee.SalesOrder.LineItemTiers.PricingType?
        public var packageSize: Int32?
        public var lineItemAssociationId: String?

        public init(
            startingUnit: String,
            price: String,
            endingUnit: String? = nil,
            pricingType: Chargebee.SalesOrder.LineItemTiers.PricingType? = nil,
            packageSize: Int32? = nil,
            lineItemAssociationId: String? = nil
        ) {
            self.startingUnit = startingUnit
            self.price = price
            self.endingUnit = endingUnit
            self.pricingType = pricingType
            self.packageSize = packageSize
            self.lineItemAssociationId = lineItemAssociationId
        }
    }
}

extension Chargebee.SalesOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentConfiguration: Hashable, Sendable, JSON.Coded {
        public var autoCollection: Chargebee.SalesOrder.PaymentConfiguration.AutoCollection?
        public var paymentSourceId: String?
        public var paymentIntentId: String?
        public var offlinePaymentMethod: Chargebee.SalesOrder.PaymentConfiguration.OfflinePaymentMethod?

        public init(
            autoCollection: Chargebee.SalesOrder.PaymentConfiguration.AutoCollection? = nil,
            paymentSourceId: String? = nil,
            paymentIntentId: String? = nil,
            offlinePaymentMethod: Chargebee.SalesOrder.PaymentConfiguration.OfflinePaymentMethod? = nil
        ) {
            self.autoCollection = autoCollection
            self.paymentSourceId = paymentSourceId
            self.paymentIntentId = paymentIntentId
            self.offlinePaymentMethod = offlinePaymentMethod
        }
    }
}

extension Chargebee.SalesOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingConfiguration: Hashable, Sendable, JSON.Coded {
        public var createPendingInvoices: Bool?
        public var invoiceImmediately: Bool?
        public var firstInvoicePending: Bool?
        public var invoiceUsages: Bool?
        public var netTermDays: Int32?
        public var invoiceDate: Int64?
        public var nextRenewalDate: Int64?
        public var trialEnd: Int64?
        public var billingCyclesToInvoice: Int32?
        public var billingAlignmentMode: Chargebee.SalesOrder.BillingConfiguration.BillingAlignmentMode?

        public init(
            createPendingInvoices: Bool? = nil,
            invoiceImmediately: Bool? = nil,
            firstInvoicePending: Bool? = nil,
            invoiceUsages: Bool? = nil,
            netTermDays: Int32? = nil,
            invoiceDate: Int64? = nil,
            nextRenewalDate: Int64? = nil,
            trialEnd: Int64? = nil,
            billingCyclesToInvoice: Int32? = nil,
            billingAlignmentMode: Chargebee.SalesOrder.BillingConfiguration.BillingAlignmentMode? = nil
        ) {
            self.createPendingInvoices = createPendingInvoices
            self.invoiceImmediately = invoiceImmediately
            self.firstInvoicePending = firstInvoicePending
            self.invoiceUsages = invoiceUsages
            self.netTermDays = netTermDays
            self.invoiceDate = invoiceDate
            self.nextRenewalDate = nextRenewalDate
            self.trialEnd = trialEnd
            self.billingCyclesToInvoice = billingCyclesToInvoice
            self.billingAlignmentMode = billingAlignmentMode
        }
    }
}

extension Chargebee.SalesOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RenewalTerm: Hashable, Sendable, JSON.Coded {
        public var endOfTermAction: Chargebee.SalesOrder.RenewalTerm.EndOfTermAction
        public var cancellationCutoffPeriod: Int32?
        public var renewalBillingCycles: Int32?

        public init(endOfTermAction: Chargebee.SalesOrder.RenewalTerm.EndOfTermAction, cancellationCutoffPeriod: Int32? = nil, renewalBillingCycles: Int32? = nil) {
            self.endOfTermAction = endOfTermAction
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
            self.renewalBillingCycles = renewalBillingCycles
        }
    }
}

extension Chargebee.SalesOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditLines: Hashable, Sendable, JSON.Coded {
        public var amount: String
        public var unitPrice: String
        public var quantity: String?
        public var lineItemAssociationId: String?

        public init(amount: String, unitPrice: String, quantity: String? = nil, lineItemAssociationId: String? = nil) {
            self.amount = amount
            self.unitPrice = unitPrice
            self.quantity = quantity
            self.lineItemAssociationId = lineItemAssociationId
        }
    }
}

extension Chargebee.SalesOrder {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntitlementOverrides: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var featureId: String
        public var entityId: String
        public var entityType: Chargebee.SalesOrder.EntitlementOverrides.EntityType
        public var isEnabled: Bool
        public var startDate: Int64
        public var value: String?
        public var endDate: Int64?

        public init(
            id: String,
            featureId: String,
            entityId: String,
            entityType: Chargebee.SalesOrder.EntitlementOverrides.EntityType,
            isEnabled: Bool,
            startDate: Int64,
            value: String? = nil,
            endDate: Int64? = nil
        ) {
            self.id = id
            self.featureId = featureId
            self.entityId = entityId
            self.entityType = entityType
            self.isEnabled = isEnabled
            self.startDate = startDate
            self.value = value
            self.endDate = endDate
        }
    }
}
