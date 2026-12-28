public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemPrice: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var pricingModel: Chargebee.ItemPrice.PricingModel
        public var currencyCode: String
        public var freeQuantity: Int32
        public var createdAt: Int64
        public var deleted: Bool
        public var itemFamilyId: String?
        public var itemId: String?
        public var description: String?
        public var status: Chargebee.ItemPrice.Status?
        public var externalName: String?
        public var priceVariantId: String?
        public var priceRampId: String?
        public var prorationType: Chargebee.ItemPrice.ProrationType?
        public var price: Int64?
        public var priceInDecimal: String?
        public var period: Int32?
        public var periodUnit: Chargebee.ItemPrice.PeriodUnit?
        public var trialPeriod: Int32?
        public var trialPeriodUnit: Chargebee.ItemPrice.TrialPeriodUnit?
        public var trialEndAction: Chargebee.ItemPrice.TrialEndAction?
        public var shippingPeriod: Int32?
        public var shippingPeriodUnit: Chargebee.ItemPrice.ShippingPeriodUnit?
        public var billingCycles: Int32?
        public var freeQuantityInDecimal: String?
        public var channel: Chargebee.ItemPrice.Channel?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var usageAccumulationResetFrequency: Chargebee.ItemPrice.UsageAccumulationResetFrequency?
        public var archivedAt: Int64?
        public var invoiceNotes: String?
        public var isTaxable: Bool?
        public var metadata: JSON?
        public var itemType: Chargebee.ItemPrice.ItemType?
        public var showDescriptionInInvoices: Bool?
        public var showDescriptionInQuotes: Bool?
        public var businessEntityId: String?
        public var tiers: [Chargebee.ItemPrice.Tiers]?
        public var taxDetail: Chargebee.ItemPrice.TaxDetail?
        public var taxProvidersFields: [Chargebee.ItemPrice.TaxProvidersFields]?
        public var accountingDetail: Chargebee.ItemPrice.AccountingDetail?
        @Rest
        public var additional: [String: JSON]

        @inline(never)
        public init(
            id: String,
            name: String,
            pricingModel: Chargebee.ItemPrice.PricingModel,
            currencyCode: String,
            freeQuantity: Int32,
            createdAt: Int64,
            deleted: Bool,
            itemFamilyId: String? = nil,
            itemId: String? = nil,
            description: String? = nil,
            status: Chargebee.ItemPrice.Status? = nil,
            externalName: String? = nil,
            priceVariantId: String? = nil,
            priceRampId: String? = nil,
            prorationType: Chargebee.ItemPrice.ProrationType? = nil,
            price: Int64? = nil,
            priceInDecimal: String? = nil,
            period: Int32? = nil,
            periodUnit: Chargebee.ItemPrice.PeriodUnit? = nil,
            trialPeriod: Int32? = nil,
            trialPeriodUnit: Chargebee.ItemPrice.TrialPeriodUnit? = nil,
            trialEndAction: Chargebee.ItemPrice.TrialEndAction? = nil,
            shippingPeriod: Int32? = nil,
            shippingPeriodUnit: Chargebee.ItemPrice.ShippingPeriodUnit? = nil,
            billingCycles: Int32? = nil,
            freeQuantityInDecimal: String? = nil,
            channel: Chargebee.ItemPrice.Channel? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            usageAccumulationResetFrequency: Chargebee.ItemPrice.UsageAccumulationResetFrequency? = nil,
            archivedAt: Int64? = nil,
            invoiceNotes: String? = nil,
            isTaxable: Bool? = nil,
            metadata: JSON? = nil,
            itemType: Chargebee.ItemPrice.ItemType? = nil,
            showDescriptionInInvoices: Bool? = nil,
            showDescriptionInQuotes: Bool? = nil,
            businessEntityId: String? = nil,
            tiers: [Chargebee.ItemPrice.Tiers]? = nil,
            taxDetail: Chargebee.ItemPrice.TaxDetail? = nil,
            taxProvidersFields: [Chargebee.ItemPrice.TaxProvidersFields]? = nil,
            accountingDetail: Chargebee.ItemPrice.AccountingDetail? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.id = id
            self.name = name
            self.pricingModel = pricingModel
            self.currencyCode = currencyCode
            self.freeQuantity = freeQuantity
            self.createdAt = createdAt
            self.deleted = deleted
            self.itemFamilyId = itemFamilyId
            self.itemId = itemId
            self.description = description
            self.status = status
            self.externalName = externalName
            self.priceVariantId = priceVariantId
            self.priceRampId = priceRampId
            self.prorationType = prorationType
            self.price = price
            self.priceInDecimal = priceInDecimal
            self.period = period
            self.periodUnit = periodUnit
            self.trialPeriod = trialPeriod
            self.trialPeriodUnit = trialPeriodUnit
            self.trialEndAction = trialEndAction
            self.shippingPeriod = shippingPeriod
            self.shippingPeriodUnit = shippingPeriodUnit
            self.billingCycles = billingCycles
            self.freeQuantityInDecimal = freeQuantityInDecimal
            self.channel = channel
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.usageAccumulationResetFrequency = usageAccumulationResetFrequency
            self.archivedAt = archivedAt
            self.invoiceNotes = invoiceNotes
            self.isTaxable = isTaxable
            self.metadata = metadata
            self.itemType = itemType
            self.showDescriptionInInvoices = showDescriptionInInvoices
            self.showDescriptionInQuotes = showDescriptionInQuotes
            self.businessEntityId = businessEntityId
            self.tiers = tiers
            self.taxDetail = taxDetail
            self.taxProvidersFields = taxProvidersFields
            self.accountingDetail = accountingDetail
            self.additional = additional
        }
    }
}

extension Chargebee.ItemPrice.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "archived": .archived
            case "deleted": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .archived: "archived"
        case .deleted: "deleted"
        case .other(let value): value
        }
    }
}

extension Chargebee.ItemPrice.ProrationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "site_default": .siteDefault
            case "partial_term": .partialTerm
            case "full_term": .fullTerm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .siteDefault: "site_default"
        case .partialTerm: "partial_term"
        case .fullTerm: "full_term"
        case .other(let value): value
        }
    }
}

extension Chargebee.ItemPrice.PricingModel {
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

extension Chargebee.ItemPrice.PeriodUnit {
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

extension Chargebee.ItemPrice.TrialPeriodUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "day": .day
            case "month": .month
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .day: "day"
        case .month: "month"
        case .other(let value): value
        }
    }
}

extension Chargebee.ItemPrice.TrialEndAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "site_default": .siteDefault
            case "activate_subscription": .activateSubscription
            case "cancel_subscription": .cancelSubscription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .siteDefault: "site_default"
        case .activateSubscription: "activate_subscription"
        case .cancelSubscription: "cancel_subscription"
        case .other(let value): value
        }
    }
}

extension Chargebee.ItemPrice.ShippingPeriodUnit {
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

extension Chargebee.ItemPrice.Channel {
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

extension Chargebee.ItemPrice.UsageAccumulationResetFrequency {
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

extension Chargebee.ItemPrice.ItemType {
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

extension Chargebee.ItemPrice.Tiers.PricingType {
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

extension Chargebee.ItemPrice.Tiers {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perUnit
        case flatFee
        case package
        case other(String)
    }
}

extension Chargebee.ItemPrice.TaxDetail.AvalaraSaleType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wholesale": .wholesale
            case "retail": .retail
            case "consumed": .consumed
            case "vendor_use": .vendorUse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wholesale: "wholesale"
        case .retail: "retail"
        case .consumed: "consumed"
        case .vendorUse: "vendor_use"
        case .other(let value): value
        }
    }
}

extension Chargebee.ItemPrice.TaxDetail {
    public enum AvalaraSaleType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wholesale
        case retail
        case consumed
        case vendorUse
        case other(String)
    }
}

extension Chargebee.ItemPrice {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case deleted
        case other(String)
    }
}

extension Chargebee.ItemPrice {
    public enum ProrationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case siteDefault
        case partialTerm
        case fullTerm
        case other(String)
    }
}

extension Chargebee.ItemPrice {
    public enum PricingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flatFee
        case perUnit
        case tiered
        case volume
        case stairstep
        case other(String)
    }
}

extension Chargebee.ItemPrice {
    public enum PeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension Chargebee.ItemPrice {
    public enum TrialPeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case month
        case other(String)
    }
}

extension Chargebee.ItemPrice {
    public enum TrialEndAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case siteDefault
        case activateSubscription
        case cancelSubscription
        case other(String)
    }
}

extension Chargebee.ItemPrice {
    public enum ShippingPeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension Chargebee.ItemPrice {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case web
        case appStore
        case playStore
        case other(String)
    }
}

extension Chargebee.ItemPrice {
    public enum UsageAccumulationResetFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case never
        case subscriptionBillingFrequency
        case other(String)
    }
}

extension Chargebee.ItemPrice {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plan
        case addon
        case charge
        case other(String)
    }
}

extension Chargebee.ItemPrice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tiers: Hashable, Sendable, JSON.Coded {
        public var startingUnit: Int32
        public var price: Int64
        public var endingUnit: Int32?
        public var startingUnitInDecimal: String?
        public var endingUnitInDecimal: String?
        public var priceInDecimal: String?
        public var pricingType: Chargebee.ItemPrice.Tiers.PricingType?
        public var packageSize: Int32?

        public init(
            startingUnit: Int32,
            price: Int64,
            endingUnit: Int32? = nil,
            startingUnitInDecimal: String? = nil,
            endingUnitInDecimal: String? = nil,
            priceInDecimal: String? = nil,
            pricingType: Chargebee.ItemPrice.Tiers.PricingType? = nil,
            packageSize: Int32? = nil
        ) {
            self.startingUnit = startingUnit
            self.price = price
            self.endingUnit = endingUnit
            self.startingUnitInDecimal = startingUnitInDecimal
            self.endingUnitInDecimal = endingUnitInDecimal
            self.priceInDecimal = priceInDecimal
            self.pricingType = pricingType
            self.packageSize = packageSize
        }
    }
}

extension Chargebee.ItemPrice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxDetail: Hashable, Sendable, JSON.Coded {
        public var taxProfileId: String?
        public var avalaraSaleType: Chargebee.ItemPrice.TaxDetail.AvalaraSaleType?
        public var avalaraTransactionType: Int32?
        public var avalaraServiceType: Int32?
        public var avalaraTaxCode: String?
        public var hsnCode: String?
        public var taxjarProductCode: String?

        public init(
            taxProfileId: String? = nil,
            avalaraSaleType: Chargebee.ItemPrice.TaxDetail.AvalaraSaleType? = nil,
            avalaraTransactionType: Int32? = nil,
            avalaraServiceType: Int32? = nil,
            avalaraTaxCode: String? = nil,
            hsnCode: String? = nil,
            taxjarProductCode: String? = nil
        ) {
            self.taxProfileId = taxProfileId
            self.avalaraSaleType = avalaraSaleType
            self.avalaraTransactionType = avalaraTransactionType
            self.avalaraServiceType = avalaraServiceType
            self.avalaraTaxCode = avalaraTaxCode
            self.hsnCode = hsnCode
            self.taxjarProductCode = taxjarProductCode
        }
    }
}

extension Chargebee.ItemPrice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxProvidersFields: Hashable, Sendable, JSON.Coded {
        public var providerName: String
        public var fieldId: String
        public var fieldValue: String

        public init(providerName: String, fieldId: String, fieldValue: String) {
            self.providerName = providerName
            self.fieldId = fieldId
            self.fieldValue = fieldValue
        }
    }
}

extension Chargebee.ItemPrice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountingDetail: Hashable, Sendable, JSON.Coded {
        public var sku: String?
        public var accountingCode: String?
        public var accountingCategory1: String?
        public var accountingCategory2: String?
        public var accountingCategory3: String?
        public var accountingCategory4: String?

        public init(
            sku: String? = nil,
            accountingCode: String? = nil,
            accountingCategory1: String? = nil,
            accountingCategory2: String? = nil,
            accountingCategory3: String? = nil,
            accountingCategory4: String? = nil
        ) {
            self.sku = sku
            self.accountingCode = accountingCode
            self.accountingCategory1 = accountingCategory1
            self.accountingCategory2 = accountingCategory2
            self.accountingCategory3 = accountingCategory3
            self.accountingCategory4 = accountingCategory4
        }
    }
}
