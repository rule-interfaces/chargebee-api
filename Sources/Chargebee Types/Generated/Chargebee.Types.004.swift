public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnbilledCharge: Hashable, Sendable, JSON.Coded {
        public var currencyCode: String
        public var entityType: Chargebee.UnbilledCharge.EntityType
        public var isVoided: Bool
        public var updatedAt: Int64
        public var deleted: Bool
        public var id: String?
        public var customerId: String?
        public var subscriptionId: String?
        public var dateFrom: Int64?
        public var dateTo: Int64?
        public var unitAmount: Int64?
        public var pricingModel: Chargebee.UnbilledCharge.PricingModel?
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
        public var isAdvanceCharge: Bool?
        public var businessEntityId: String?
        public var tiers: [Chargebee.UnbilledCharge.Tiers]?

        public init(
            currencyCode: String,
            entityType: Chargebee.UnbilledCharge.EntityType,
            isVoided: Bool,
            updatedAt: Int64,
            deleted: Bool,
            id: String? = nil,
            customerId: String? = nil,
            subscriptionId: String? = nil,
            dateFrom: Int64? = nil,
            dateTo: Int64? = nil,
            unitAmount: Int64? = nil,
            pricingModel: Chargebee.UnbilledCharge.PricingModel? = nil,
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
            isAdvanceCharge: Bool? = nil,
            businessEntityId: String? = nil,
            tiers: [Chargebee.UnbilledCharge.Tiers]? = nil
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
            self.isAdvanceCharge = isAdvanceCharge
            self.businessEntityId = businessEntityId
            self.tiers = tiers
        }
    }
}

extension Chargebee.UnbilledCharge.PricingModel {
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

extension Chargebee.UnbilledCharge.EntityType {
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

extension Chargebee.UnbilledCharge.Tiers.PricingType {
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

extension Chargebee.UnbilledCharge.Tiers {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perUnit
        case flatFee
        case package
        case other(String)
    }
}

extension Chargebee.UnbilledCharge {
    public enum PricingModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flatFee
        case perUnit
        case tiered
        case volume
        case stairstep
        case other(String)
    }
}

extension Chargebee.UnbilledCharge {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case adhoc
        case planItemPrice
        case addonItemPrice
        case chargeItemPrice
        case other(String)
    }
}

extension Chargebee.UnbilledCharge {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tiers: Hashable, Sendable, JSON.Coded {
        public var startingUnit: Int32
        public var quantityUsed: Int32
        public var unitAmount: Int64
        public var endingUnit: Int32?
        public var startingUnitInDecimal: String?
        public var endingUnitInDecimal: String?
        public var quantityUsedInDecimal: String?
        public var unitAmountInDecimal: String?
        public var pricingType: Chargebee.UnbilledCharge.Tiers.PricingType?
        public var packageSize: Int32?

        public init(
            startingUnit: Int32,
            quantityUsed: Int32,
            unitAmount: Int64,
            endingUnit: Int32? = nil,
            startingUnitInDecimal: String? = nil,
            endingUnitInDecimal: String? = nil,
            quantityUsedInDecimal: String? = nil,
            unitAmountInDecimal: String? = nil,
            pricingType: Chargebee.UnbilledCharge.Tiers.PricingType? = nil,
            packageSize: Int32? = nil
        ) {
            self.startingUnit = startingUnit
            self.quantityUsed = quantityUsed
            self.unitAmount = unitAmount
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
