public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ramp: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var subscriptionId: String
        public var effectiveFrom: Int64
        public var status: Chargebee.Ramp.Status
        public var createdAt: Int64
        public var deleted: Bool
        public var description: String?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var itemsToRemove: [String]?
        public var couponsToRemove: [String]?
        public var discountsToRemove: [String]?
        public var itemsToAdd: [Chargebee.Ramp.ItemsToAdd]?
        public var itemsToUpdate: [Chargebee.Ramp.ItemsToUpdate]?
        public var couponsToAdd: [Chargebee.Ramp.CouponsToAdd]?
        public var discountsToAdd: [Chargebee.Ramp.DiscountsToAdd]?
        public var itemTiers: [Chargebee.Ramp.ItemTiers]?
        public var contractTerm: Chargebee.Ramp.ContractTerm?
        public var billingConfiguration: Chargebee.Ramp.BillingConfiguration?
        public var statusTransitionReason: Chargebee.Ramp.StatusTransitionReason?
        public var entitlementOverridesToAdd: [Chargebee.Ramp.EntitlementOverridesToAdd]?
        public var entitlementOverridesToUpdate: [Chargebee.Ramp.EntitlementOverridesToUpdate]?
        public var entitlementOverridesToRemove: [Chargebee.Ramp.EntitlementOverridesToRemove]?
        public var creditUnitGrantsToAdd: [Chargebee.Ramp.CreditUnitGrantsToAdd]?
        public var creditUnitGrantsToUpdate: [Chargebee.Ramp.CreditUnitGrantsToUpdate]?
        public var creditUnitGrantsToRemove: [Chargebee.Ramp.CreditUnitGrantsToRemove]?

        public init(
            id: String,
            subscriptionId: String,
            effectiveFrom: Int64,
            status: Chargebee.Ramp.Status,
            createdAt: Int64,
            deleted: Bool,
            description: String? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            itemsToRemove: [String]? = nil,
            couponsToRemove: [String]? = nil,
            discountsToRemove: [String]? = nil,
            itemsToAdd: [Chargebee.Ramp.ItemsToAdd]? = nil,
            itemsToUpdate: [Chargebee.Ramp.ItemsToUpdate]? = nil,
            couponsToAdd: [Chargebee.Ramp.CouponsToAdd]? = nil,
            discountsToAdd: [Chargebee.Ramp.DiscountsToAdd]? = nil,
            itemTiers: [Chargebee.Ramp.ItemTiers]? = nil,
            contractTerm: Chargebee.Ramp.ContractTerm? = nil,
            billingConfiguration: Chargebee.Ramp.BillingConfiguration? = nil,
            statusTransitionReason: Chargebee.Ramp.StatusTransitionReason? = nil,
            entitlementOverridesToAdd: [Chargebee.Ramp.EntitlementOverridesToAdd]? = nil,
            entitlementOverridesToUpdate: [Chargebee.Ramp.EntitlementOverridesToUpdate]? = nil,
            entitlementOverridesToRemove: [Chargebee.Ramp.EntitlementOverridesToRemove]? = nil,
            creditUnitGrantsToAdd: [Chargebee.Ramp.CreditUnitGrantsToAdd]? = nil,
            creditUnitGrantsToUpdate: [Chargebee.Ramp.CreditUnitGrantsToUpdate]? = nil,
            creditUnitGrantsToRemove: [Chargebee.Ramp.CreditUnitGrantsToRemove]? = nil
        ) {
            self.id = id
            self.subscriptionId = subscriptionId
            self.effectiveFrom = effectiveFrom
            self.status = status
            self.createdAt = createdAt
            self.deleted = deleted
            self.description = description
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.itemsToRemove = itemsToRemove
            self.couponsToRemove = couponsToRemove
            self.discountsToRemove = discountsToRemove
            self.itemsToAdd = itemsToAdd
            self.itemsToUpdate = itemsToUpdate
            self.couponsToAdd = couponsToAdd
            self.discountsToAdd = discountsToAdd
            self.itemTiers = itemTiers
            self.contractTerm = contractTerm
            self.billingConfiguration = billingConfiguration
            self.statusTransitionReason = statusTransitionReason
            self.entitlementOverridesToAdd = entitlementOverridesToAdd
            self.entitlementOverridesToUpdate = entitlementOverridesToUpdate
            self.entitlementOverridesToRemove = entitlementOverridesToRemove
            self.creditUnitGrantsToAdd = creditUnitGrantsToAdd
            self.creditUnitGrantsToUpdate = creditUnitGrantsToUpdate
            self.creditUnitGrantsToRemove = creditUnitGrantsToRemove
        }
    }
}

extension Chargebee.Ramp.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scheduled": .scheduled
            case "succeeded": .succeeded
            case "failed": .failed
            case "draft": .draft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "scheduled"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .draft: "draft"
        case .other(let value): value
        }
    }
}

extension Chargebee.Ramp.ItemsToAdd.ItemType {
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

extension Chargebee.Ramp.ItemsToAdd.ChargeOnOption {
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

extension Chargebee.Ramp.ItemsToAdd.ProrationType {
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

extension Chargebee.Ramp.ItemsToAdd.ChargeOnEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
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
        case .subscriptionTrialStart: "subscription_trial_start"
        case .planActivation: "plan_activation"
        case .subscriptionActivation: "subscription_activation"
        case .contractTermination: "contract_termination"
        case .other(let value): value
        }
    }
}

extension Chargebee.Ramp.ItemsToAdd {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plan
        case addon
        case charge
        case other(String)
    }
}

extension Chargebee.Ramp.ItemsToAdd {
    public enum ChargeOnOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediately
        case onEvent
        case other(String)
    }
}

extension Chargebee.Ramp.ItemsToAdd {
    public enum ProrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullTerm
        case partialTerm
        case none
        case other(String)
    }
}

extension Chargebee.Ramp.ItemsToAdd {
    public enum ChargeOnEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscriptionTrialStart
        case planActivation
        case subscriptionActivation
        case contractTermination
        case other(String)
    }
}

extension Chargebee.Ramp.ItemsToUpdate.ItemType {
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

extension Chargebee.Ramp.ItemsToUpdate.ChargeOnOption {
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

extension Chargebee.Ramp.ItemsToUpdate.ProrationType {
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

extension Chargebee.Ramp.ItemsToUpdate.ChargeOnEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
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
        case .subscriptionTrialStart: "subscription_trial_start"
        case .planActivation: "plan_activation"
        case .subscriptionActivation: "subscription_activation"
        case .contractTermination: "contract_termination"
        case .other(let value): value
        }
    }
}

extension Chargebee.Ramp.ItemsToUpdate {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plan
        case addon
        case charge
        case other(String)
    }
}

extension Chargebee.Ramp.ItemsToUpdate {
    public enum ChargeOnOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediately
        case onEvent
        case other(String)
    }
}

extension Chargebee.Ramp.ItemsToUpdate {
    public enum ProrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fullTerm
        case partialTerm
        case none
        case other(String)
    }
}

extension Chargebee.Ramp.ItemsToUpdate {
    public enum ChargeOnEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subscriptionTrialStart
        case planActivation
        case subscriptionActivation
        case contractTermination
        case other(String)
    }
}

extension Chargebee.Ramp.DiscountsToAdd.TypeValue {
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

extension Chargebee.Ramp.DiscountsToAdd.DurationType {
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

extension Chargebee.Ramp.DiscountsToAdd.PeriodUnit {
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

extension Chargebee.Ramp.DiscountsToAdd.ApplyOn {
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

extension Chargebee.Ramp.DiscountsToAdd {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedAmount
        case percentage
        case offerQuantity
        case other(String)
    }
}

extension Chargebee.Ramp.DiscountsToAdd {
    public enum DurationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oneTime
        case forever
        case limitedPeriod
        case other(String)
    }
}

extension Chargebee.Ramp.DiscountsToAdd {
    public enum PeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension Chargebee.Ramp.DiscountsToAdd {
    public enum ApplyOn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invoiceAmount
        case specificItemPrice
        case other(String)
    }
}

extension Chargebee.Ramp.ItemTiers.PricingType {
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

extension Chargebee.Ramp.ItemTiers {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perUnit
        case flatFee
        case package
        case other(String)
    }
}

extension Chargebee.Ramp.ContractTerm.ActionAtTermEnd {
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

extension Chargebee.Ramp.ContractTerm {
    public enum ActionAtTermEnd: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case renew
        case evergreen
        case cancel
        case renewOnce
        case other(String)
    }
}

extension Chargebee.Ramp.EntitlementOverridesToAdd.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan_price": .planPrice
            case "addon_price": .addonPrice
            case "charge": .charge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .planPrice: "plan_price"
        case .addonPrice: "addon_price"
        case .charge: "charge"
        case .other(let value): value
        }
    }
}

extension Chargebee.Ramp.EntitlementOverridesToAdd {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case planPrice
        case addonPrice
        case charge
        case other(String)
    }
}

extension Chargebee.Ramp.EntitlementOverridesToUpdate.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan_price": .planPrice
            case "addon_price": .addonPrice
            case "charge": .charge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .planPrice: "plan_price"
        case .addonPrice: "addon_price"
        case .charge: "charge"
        case .other(let value): value
        }
    }
}

extension Chargebee.Ramp.EntitlementOverridesToUpdate {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case planPrice
        case addonPrice
        case charge
        case other(String)
    }
}

extension Chargebee.Ramp.EntitlementOverridesToRemove.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan_price": .planPrice
            case "addon_price": .addonPrice
            case "charge": .charge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .planPrice: "plan_price"
        case .addonPrice: "addon_price"
        case .charge: "charge"
        case .other(let value): value
        }
    }
}

extension Chargebee.Ramp.EntitlementOverridesToRemove {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case planPrice
        case addonPrice
        case charge
        case other(String)
    }
}

extension Chargebee.Ramp.CreditUnitGrantsToAdd.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan_price": .planPrice
            case "addon_price": .addonPrice
            case "charge_price": .chargePrice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .planPrice: "plan_price"
        case .addonPrice: "addon_price"
        case .chargePrice: "charge_price"
        case .other(let value): value
        }
    }
}

extension Chargebee.Ramp.CreditUnitGrantsToAdd.UnitType {
    public var description: String { rawValue }
}

extension Chargebee.Ramp.CreditUnitGrantsToAdd {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case planPrice
        case addonPrice
        case chargePrice
        case other(String)
    }
}

extension Chargebee.Ramp.CreditUnitGrantsToAdd {
    public enum UnitType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customPricingUnit = "custom_pricing_unit"
    }
}

extension Chargebee.Ramp.CreditUnitGrantsToUpdate.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan_price": .planPrice
            case "addon_price": .addonPrice
            case "charge_price": .chargePrice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .planPrice: "plan_price"
        case .addonPrice: "addon_price"
        case .chargePrice: "charge_price"
        case .other(let value): value
        }
    }
}

extension Chargebee.Ramp.CreditUnitGrantsToUpdate.UnitType {
    public var description: String { rawValue }
}

extension Chargebee.Ramp.CreditUnitGrantsToUpdate {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case planPrice
        case addonPrice
        case chargePrice
        case other(String)
    }
}

extension Chargebee.Ramp.CreditUnitGrantsToUpdate {
    public enum UnitType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customPricingUnit = "custom_pricing_unit"
    }
}

extension Chargebee.Ramp.CreditUnitGrantsToRemove.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan_price": .planPrice
            case "addon_price": .addonPrice
            case "charge_price": .chargePrice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .planPrice: "plan_price"
        case .addonPrice: "addon_price"
        case .chargePrice: "charge_price"
        case .other(let value): value
        }
    }
}

extension Chargebee.Ramp.CreditUnitGrantsToRemove.UnitType {
    public var description: String { rawValue }
}

extension Chargebee.Ramp.CreditUnitGrantsToRemove {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case planPrice
        case addonPrice
        case chargePrice
        case other(String)
    }
}

extension Chargebee.Ramp.CreditUnitGrantsToRemove {
    public enum UnitType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customPricingUnit = "custom_pricing_unit"
    }
}

extension Chargebee.Ramp {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case succeeded
        case failed
        case draft
        case other(String)
    }
}

extension Chargebee.Ramp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemsToAdd: Hashable, Sendable, JSON.Coded {
        public var itemPriceId: String
        public var itemType: Chargebee.Ramp.ItemsToAdd.ItemType
        public var quantity: Int32?
        public var quantityInDecimal: String?
        public var unitPrice: Int64?
        public var unitPriceInDecimal: String?
        public var amount: Int64?
        public var amountInDecimal: String?
        public var freeQuantity: Int32?
        public var freeQuantityInDecimal: String?
        public var billingCycles: Int32?
        public var servicePeriodDays: Int32?
        public var meteredQuantity: String?
        public var chargeOnce: Bool?
        public var chargeOnOption: Chargebee.Ramp.ItemsToAdd.ChargeOnOption?
        public var description: String?
        public var prorationType: Chargebee.Ramp.ItemsToAdd.ProrationType?
        public var chargeOnEvent: Chargebee.Ramp.ItemsToAdd.ChargeOnEvent?

        public init(
            itemPriceId: String,
            itemType: Chargebee.Ramp.ItemsToAdd.ItemType,
            quantity: Int32? = nil,
            quantityInDecimal: String? = nil,
            unitPrice: Int64? = nil,
            unitPriceInDecimal: String? = nil,
            amount: Int64? = nil,
            amountInDecimal: String? = nil,
            freeQuantity: Int32? = nil,
            freeQuantityInDecimal: String? = nil,
            billingCycles: Int32? = nil,
            servicePeriodDays: Int32? = nil,
            meteredQuantity: String? = nil,
            chargeOnce: Bool? = nil,
            chargeOnOption: Chargebee.Ramp.ItemsToAdd.ChargeOnOption? = nil,
            description: String? = nil,
            prorationType: Chargebee.Ramp.ItemsToAdd.ProrationType? = nil,
            chargeOnEvent: Chargebee.Ramp.ItemsToAdd.ChargeOnEvent? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.itemType = itemType
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.unitPrice = unitPrice
            self.unitPriceInDecimal = unitPriceInDecimal
            self.amount = amount
            self.amountInDecimal = amountInDecimal
            self.freeQuantity = freeQuantity
            self.freeQuantityInDecimal = freeQuantityInDecimal
            self.billingCycles = billingCycles
            self.servicePeriodDays = servicePeriodDays
            self.meteredQuantity = meteredQuantity
            self.chargeOnce = chargeOnce
            self.chargeOnOption = chargeOnOption
            self.description = description
            self.prorationType = prorationType
            self.chargeOnEvent = chargeOnEvent
        }
    }
}

extension Chargebee.Ramp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemsToUpdate: Hashable, Sendable, JSON.Coded {
        public var itemPriceId: String
        public var itemType: Chargebee.Ramp.ItemsToUpdate.ItemType
        public var quantity: Int32?
        public var quantityInDecimal: String?
        public var unitPrice: Int64?
        public var unitPriceInDecimal: String?
        public var amount: Int64?
        public var amountInDecimal: String?
        public var freeQuantity: Int32?
        public var freeQuantityInDecimal: String?
        public var billingCycles: Int32?
        public var servicePeriodDays: Int32?
        public var meteredQuantity: String?
        public var chargeOnce: Bool?
        public var chargeOnOption: Chargebee.Ramp.ItemsToUpdate.ChargeOnOption?
        public var description: String?
        public var prorationType: Chargebee.Ramp.ItemsToUpdate.ProrationType?
        public var chargeOnEvent: Chargebee.Ramp.ItemsToUpdate.ChargeOnEvent?

        public init(
            itemPriceId: String,
            itemType: Chargebee.Ramp.ItemsToUpdate.ItemType,
            quantity: Int32? = nil,
            quantityInDecimal: String? = nil,
            unitPrice: Int64? = nil,
            unitPriceInDecimal: String? = nil,
            amount: Int64? = nil,
            amountInDecimal: String? = nil,
            freeQuantity: Int32? = nil,
            freeQuantityInDecimal: String? = nil,
            billingCycles: Int32? = nil,
            servicePeriodDays: Int32? = nil,
            meteredQuantity: String? = nil,
            chargeOnce: Bool? = nil,
            chargeOnOption: Chargebee.Ramp.ItemsToUpdate.ChargeOnOption? = nil,
            description: String? = nil,
            prorationType: Chargebee.Ramp.ItemsToUpdate.ProrationType? = nil,
            chargeOnEvent: Chargebee.Ramp.ItemsToUpdate.ChargeOnEvent? = nil
        ) {
            self.itemPriceId = itemPriceId
            self.itemType = itemType
            self.quantity = quantity
            self.quantityInDecimal = quantityInDecimal
            self.unitPrice = unitPrice
            self.unitPriceInDecimal = unitPriceInDecimal
            self.amount = amount
            self.amountInDecimal = amountInDecimal
            self.freeQuantity = freeQuantity
            self.freeQuantityInDecimal = freeQuantityInDecimal
            self.billingCycles = billingCycles
            self.servicePeriodDays = servicePeriodDays
            self.meteredQuantity = meteredQuantity
            self.chargeOnce = chargeOnce
            self.chargeOnOption = chargeOnOption
            self.description = description
            self.prorationType = prorationType
            self.chargeOnEvent = chargeOnEvent
        }
    }
}

extension Chargebee.Ramp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CouponsToAdd: Hashable, Sendable, JSON.Coded {
        public var couponId: String
        public var applyTill: Int64?

        public init(couponId: String, applyTill: Int64? = nil) {
            self.couponId = couponId
            self.applyTill = applyTill
        }
    }
}

extension Chargebee.Ramp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscountsToAdd: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: Chargebee.Ramp.DiscountsToAdd.TypeValue
        public var durationType: Chargebee.Ramp.DiscountsToAdd.DurationType
        public var includedInMrr: Bool
        public var applyOn: Chargebee.Ramp.DiscountsToAdd.ApplyOn
        public var createdAt: Int64
        public var invoiceName: String?
        public var description: String?
        public var percentage: Double?
        public var amount: Int64?
        public var quantity: Int32?
        public var period: Int32?
        public var periodUnit: Chargebee.Ramp.DiscountsToAdd.PeriodUnit?
        public var itemPriceId: String?

        public init(
            id: String,
            type: Chargebee.Ramp.DiscountsToAdd.TypeValue,
            durationType: Chargebee.Ramp.DiscountsToAdd.DurationType,
            includedInMrr: Bool,
            applyOn: Chargebee.Ramp.DiscountsToAdd.ApplyOn,
            createdAt: Int64,
            invoiceName: String? = nil,
            description: String? = nil,
            percentage: Double? = nil,
            amount: Int64? = nil,
            quantity: Int32? = nil,
            period: Int32? = nil,
            periodUnit: Chargebee.Ramp.DiscountsToAdd.PeriodUnit? = nil,
            itemPriceId: String? = nil
        ) {
            self.id = id
            self.type = type
            self.durationType = durationType
            self.includedInMrr = includedInMrr
            self.applyOn = applyOn
            self.createdAt = createdAt
            self.invoiceName = invoiceName
            self.description = description
            self.percentage = percentage
            self.amount = amount
            self.quantity = quantity
            self.period = period
            self.periodUnit = periodUnit
            self.itemPriceId = itemPriceId
        }
    }
}

extension Chargebee.Ramp {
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
        public var pricingType: Chargebee.Ramp.ItemTiers.PricingType?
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
            pricingType: Chargebee.Ramp.ItemTiers.PricingType? = nil,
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

extension Chargebee.Ramp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContractTerm: Hashable, Sendable, JSON.Coded {
        public var actionAtTermEnd: Chargebee.Ramp.ContractTerm.ActionAtTermEnd
        public var cancellationCutoffPeriod: Int32?
        public var renewalBillingCycles: Int32?

        public init(actionAtTermEnd: Chargebee.Ramp.ContractTerm.ActionAtTermEnd, cancellationCutoffPeriod: Int32? = nil, renewalBillingCycles: Int32? = nil) {
            self.actionAtTermEnd = actionAtTermEnd
            self.cancellationCutoffPeriod = cancellationCutoffPeriod
            self.renewalBillingCycles = renewalBillingCycles
        }
    }
}

extension Chargebee.Ramp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingConfiguration: Hashable, Sendable, JSON.Coded {
        public var poNumber: String?

        public init(poNumber: String? = nil) {
            self.poNumber = poNumber
        }
    }
}

extension Chargebee.Ramp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusTransitionReason: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var message: String?

        public init(code: String? = nil, message: String? = nil) {
            self.code = code
            self.message = message
        }
    }
}

extension Chargebee.Ramp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntitlementOverridesToAdd: Hashable, Sendable, JSON.Coded {
        public var entityId: String
        public var entityType: Chargebee.Ramp.EntitlementOverridesToAdd.EntityType
        public var featureId: String
        public var isEnabled: Bool
        public var value: String?

        public init(entityId: String, entityType: Chargebee.Ramp.EntitlementOverridesToAdd.EntityType, featureId: String, isEnabled: Bool, value: String? = nil) {
            self.entityId = entityId
            self.entityType = entityType
            self.featureId = featureId
            self.isEnabled = isEnabled
            self.value = value
        }
    }
}

extension Chargebee.Ramp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntitlementOverridesToUpdate: Hashable, Sendable, JSON.Coded {
        public var entityId: String
        public var entityType: Chargebee.Ramp.EntitlementOverridesToUpdate.EntityType
        public var featureId: String
        public var isEnabled: Bool
        public var value: String?

        public init(entityId: String, entityType: Chargebee.Ramp.EntitlementOverridesToUpdate.EntityType, featureId: String, isEnabled: Bool, value: String? = nil) {
            self.entityId = entityId
            self.entityType = entityType
            self.featureId = featureId
            self.isEnabled = isEnabled
            self.value = value
        }
    }
}

extension Chargebee.Ramp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntitlementOverridesToRemove: Hashable, Sendable, JSON.Coded {
        public var entityId: String
        public var entityType: Chargebee.Ramp.EntitlementOverridesToRemove.EntityType
        public var featureId: String

        public init(entityId: String, entityType: Chargebee.Ramp.EntitlementOverridesToRemove.EntityType, featureId: String) {
            self.entityId = entityId
            self.entityType = entityType
            self.featureId = featureId
        }
    }
}

extension Chargebee.Ramp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditUnitGrantsToAdd: Hashable, Sendable, JSON.Coded {
        public var entityId: String
        public var entityType: Chargebee.Ramp.CreditUnitGrantsToAdd.EntityType
        public var unitId: String
        public let unitType: Chargebee.Ramp.CreditUnitGrantsToAdd.UnitType
        public var isEnabled: Bool
        public var grantPolicies: [JSON]?

        public init(entityId: String, entityType: Chargebee.Ramp.CreditUnitGrantsToAdd.EntityType, unitId: String, isEnabled: Bool, grantPolicies: [JSON]? = nil) {
            self.entityId = entityId
            self.entityType = entityType
            self.unitId = unitId
            self.isEnabled = isEnabled
            self.grantPolicies = grantPolicies
            self.unitType = .customPricingUnit
        }

        private init(
            entityId: String,
            entityType: Chargebee.Ramp.CreditUnitGrantsToAdd.EntityType,
            unitId: String,
            unitType: Chargebee.Ramp.CreditUnitGrantsToAdd.UnitType,
            isEnabled: Bool,
            grantPolicies: [JSON]?
        ) {
            self.entityId = entityId
            self.entityType = entityType
            self.unitId = unitId
            self.unitType = unitType
            self.isEnabled = isEnabled
            self.grantPolicies = grantPolicies
        }
    }
}

extension Chargebee.Ramp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditUnitGrantsToUpdate: Hashable, Sendable, JSON.Coded {
        public var entityId: String
        public var entityType: Chargebee.Ramp.CreditUnitGrantsToUpdate.EntityType
        public var unitId: String
        public let unitType: Chargebee.Ramp.CreditUnitGrantsToUpdate.UnitType
        public var isEnabled: Bool
        public var grantPolicies: [JSON]?

        public init(entityId: String, entityType: Chargebee.Ramp.CreditUnitGrantsToUpdate.EntityType, unitId: String, isEnabled: Bool, grantPolicies: [JSON]? = nil) {
            self.entityId = entityId
            self.entityType = entityType
            self.unitId = unitId
            self.isEnabled = isEnabled
            self.grantPolicies = grantPolicies
            self.unitType = .customPricingUnit
        }

        private init(
            entityId: String,
            entityType: Chargebee.Ramp.CreditUnitGrantsToUpdate.EntityType,
            unitId: String,
            unitType: Chargebee.Ramp.CreditUnitGrantsToUpdate.UnitType,
            isEnabled: Bool,
            grantPolicies: [JSON]?
        ) {
            self.entityId = entityId
            self.entityType = entityType
            self.unitId = unitId
            self.unitType = unitType
            self.isEnabled = isEnabled
            self.grantPolicies = grantPolicies
        }
    }
}

extension Chargebee.Ramp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditUnitGrantsToRemove: Hashable, Sendable, JSON.Coded {
        public var entityId: String
        public var entityType: Chargebee.Ramp.CreditUnitGrantsToRemove.EntityType
        public var unitId: String
        public let unitType: Chargebee.Ramp.CreditUnitGrantsToRemove.UnitType

        public init(entityId: String, entityType: Chargebee.Ramp.CreditUnitGrantsToRemove.EntityType, unitId: String) {
            self.entityId = entityId
            self.entityType = entityType
            self.unitId = unitId
            self.unitType = .customPricingUnit
        }

        private init(entityId: String, entityType: Chargebee.Ramp.CreditUnitGrantsToRemove.EntityType, unitId: String, unitType: Chargebee.Ramp.CreditUnitGrantsToRemove.UnitType) {
            self.entityId = entityId
            self.entityType = entityType
            self.unitId = unitId
            self.unitType = unitType
        }
    }
}
