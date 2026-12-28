public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DifferentialPrice: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var itemPriceId: String
        public var parentItemId: String
        public var createdAt: Int64
        public var modifiedAt: Int64
        public var currencyCode: String
        public var deleted: Bool
        public var price: Int64?
        public var priceInDecimal: String?
        public var status: Chargebee.DifferentialPrice.Status?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var businessEntityId: String?
        public var tiers: [Chargebee.DifferentialPrice.Tiers]?
        public var parentPeriods: [Chargebee.DifferentialPrice.ParentPeriods]?

        public init(
            id: String,
            itemPriceId: String,
            parentItemId: String,
            createdAt: Int64,
            modifiedAt: Int64,
            currencyCode: String,
            deleted: Bool,
            price: Int64? = nil,
            priceInDecimal: String? = nil,
            status: Chargebee.DifferentialPrice.Status? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            businessEntityId: String? = nil,
            tiers: [Chargebee.DifferentialPrice.Tiers]? = nil,
            parentPeriods: [Chargebee.DifferentialPrice.ParentPeriods]? = nil
        ) {
            self.id = id
            self.itemPriceId = itemPriceId
            self.parentItemId = parentItemId
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.currencyCode = currencyCode
            self.deleted = deleted
            self.price = price
            self.priceInDecimal = priceInDecimal
            self.status = status
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.businessEntityId = businessEntityId
            self.tiers = tiers
            self.parentPeriods = parentPeriods
        }
    }
}

extension Chargebee.DifferentialPrice.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "deleted": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .deleted: "deleted"
        case .other(let value): value
        }
    }
}

extension Chargebee.DifferentialPrice.Tiers.PricingType {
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

extension Chargebee.DifferentialPrice.Tiers {
    public enum PricingType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perUnit
        case flatFee
        case package
        case other(String)
    }
}

extension Chargebee.DifferentialPrice.ParentPeriods.PeriodUnit {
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

extension Chargebee.DifferentialPrice.ParentPeriods {
    public enum PeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case other(String)
    }
}

extension Chargebee.DifferentialPrice {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deleted
        case other(String)
    }
}

extension Chargebee.DifferentialPrice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tiers: Hashable, Sendable, JSON.Coded {
        public var startingUnit: Int32
        public var price: Int64
        public var endingUnit: Int32?
        public var startingUnitInDecimal: String?
        public var endingUnitInDecimal: String?
        public var priceInDecimal: String?
        public var pricingType: Chargebee.DifferentialPrice.Tiers.PricingType?
        public var packageSize: Int32?

        public init(
            startingUnit: Int32,
            price: Int64,
            endingUnit: Int32? = nil,
            startingUnitInDecimal: String? = nil,
            endingUnitInDecimal: String? = nil,
            priceInDecimal: String? = nil,
            pricingType: Chargebee.DifferentialPrice.Tiers.PricingType? = nil,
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

extension Chargebee.DifferentialPrice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParentPeriods: Hashable, Sendable, JSON.Coded {
        public var periodUnit: Chargebee.DifferentialPrice.ParentPeriods.PeriodUnit
        public var period: [JSON]?

        public init(periodUnit: Chargebee.DifferentialPrice.ParentPeriods.PeriodUnit, period: [JSON]? = nil) {
            self.periodUnit = periodUnit
            self.period = period
        }
    }
}
