public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditRate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var meteredFeatureId: String
        public var creditUnitId: String
        public var unit: String?
        public var status: Chargebee.CreditRate.Status?
        public var conversionModel: Chargebee.CreditRate.ConversionModel?
        public var packageSize: JSON.Decimal?
        public var creditCost: JSON.Decimal?
        public var changeOption: Chargebee.CreditRate.ChangeOption?
        public var effectiveFrom: Int64?
        public var effectiveTo: Int64?
        public var version: Int64?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var note: String?
        public var createdBy: String?
        public var createdAt: Int64?
        public var updatedBy: String?
        public var versionStatus: Chargebee.CreditRate.VersionStatus?
        public var scheduledCreditRate: Chargebee.CreditRate.ScheduledCreditRate?

        public init(
            id: String,
            meteredFeatureId: String,
            creditUnitId: String,
            unit: String? = nil,
            status: Chargebee.CreditRate.Status? = nil,
            conversionModel: Chargebee.CreditRate.ConversionModel? = nil,
            packageSize: JSON.Decimal? = nil,
            creditCost: JSON.Decimal? = nil,
            changeOption: Chargebee.CreditRate.ChangeOption? = nil,
            effectiveFrom: Int64? = nil,
            effectiveTo: Int64? = nil,
            version: Int64? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            note: String? = nil,
            createdBy: String? = nil,
            createdAt: Int64? = nil,
            updatedBy: String? = nil,
            versionStatus: Chargebee.CreditRate.VersionStatus? = nil,
            scheduledCreditRate: Chargebee.CreditRate.ScheduledCreditRate? = nil
        ) {
            self.id = id
            self.meteredFeatureId = meteredFeatureId
            self.creditUnitId = creditUnitId
            self.unit = unit
            self.status = status
            self.conversionModel = conversionModel
            self.packageSize = packageSize
            self.creditCost = creditCost
            self.changeOption = changeOption
            self.effectiveFrom = effectiveFrom
            self.effectiveTo = effectiveTo
            self.version = version
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.note = note
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.updatedBy = updatedBy
            self.versionStatus = versionStatus
            self.scheduledCreditRate = scheduledCreditRate
        }
    }
}

extension Chargebee.CreditRate.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Chargebee.CreditRate.ConversionModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unit": .unit
            case "package": .package
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unit: "unit"
        case .package: "package"
        case .other(let value): value
        }
    }
}

extension Chargebee.CreditRate.ChangeOption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "grandfathered": .grandfathered
            case "end_of_term": .endOfTerm
            case "immediately": .immediately
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .grandfathered: "grandfathered"
        case .endOfTerm: "end_of_term"
        case .immediately: "immediately"
        case .other(let value): value
        }
    }
}

extension Chargebee.CreditRate.VersionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "scheduled": .scheduled
            case "current": .current
            case "superseded": .superseded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .scheduled: "scheduled"
        case .current: "current"
        case .superseded: "superseded"
        case .other(let value): value
        }
    }
}

extension Chargebee.CreditRate.ScheduledCreditRate.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension Chargebee.CreditRate.ScheduledCreditRate.ConversionModel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unit": .unit
            case "package": .package
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unit: "unit"
        case .package: "package"
        case .other(let value): value
        }
    }
}

extension Chargebee.CreditRate.ScheduledCreditRate.ChangeOption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "grandfathered": .grandfathered
            case "end_of_term": .endOfTerm
            case "immediately": .immediately
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .grandfathered: "grandfathered"
        case .endOfTerm: "end_of_term"
        case .immediately: "immediately"
        case .other(let value): value
        }
    }
}

extension Chargebee.CreditRate.ScheduledCreditRate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}

extension Chargebee.CreditRate.ScheduledCreditRate {
    public enum ConversionModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unit
        case package
        case other(String)
    }
}

extension Chargebee.CreditRate.ScheduledCreditRate {
    public enum ChangeOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case grandfathered
        case endOfTerm
        case immediately
        case other(String)
    }
}

extension Chargebee.CreditRate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}

extension Chargebee.CreditRate {
    public enum ConversionModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unit
        case package
        case other(String)
    }
}

extension Chargebee.CreditRate {
    public enum ChangeOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case grandfathered
        case endOfTerm
        case immediately
        case other(String)
    }
}

extension Chargebee.CreditRate {
    public enum VersionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case current
        case superseded
        case other(String)
    }
}

extension Chargebee.CreditRate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledCreditRate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var meteredFeatureId: String
        public var creditUnitId: String
        public var unit: String?
        public var status: Chargebee.CreditRate.ScheduledCreditRate.Status?
        public var conversionModel: Chargebee.CreditRate.ScheduledCreditRate.ConversionModel?
        public var packageSize: JSON.Decimal?
        public var creditCost: JSON.Decimal?
        public var changeOption: Chargebee.CreditRate.ScheduledCreditRate.ChangeOption?
        public var effectiveFrom: Int64?
        public var effectiveTo: Int64?
        public var version: Int64?
        public var updatedAt: Int64?
        public var note: String?
        public var createdBy: String?
        public var createdAt: Int64?
        public var updatedBy: String?

        public init(
            id: String,
            meteredFeatureId: String,
            creditUnitId: String,
            unit: String? = nil,
            status: Chargebee.CreditRate.ScheduledCreditRate.Status? = nil,
            conversionModel: Chargebee.CreditRate.ScheduledCreditRate.ConversionModel? = nil,
            packageSize: JSON.Decimal? = nil,
            creditCost: JSON.Decimal? = nil,
            changeOption: Chargebee.CreditRate.ScheduledCreditRate.ChangeOption? = nil,
            effectiveFrom: Int64? = nil,
            effectiveTo: Int64? = nil,
            version: Int64? = nil,
            updatedAt: Int64? = nil,
            note: String? = nil,
            createdBy: String? = nil,
            createdAt: Int64? = nil,
            updatedBy: String? = nil
        ) {
            self.id = id
            self.meteredFeatureId = meteredFeatureId
            self.creditUnitId = creditUnitId
            self.unit = unit
            self.status = status
            self.conversionModel = conversionModel
            self.packageSize = packageSize
            self.creditCost = creditCost
            self.changeOption = changeOption
            self.effectiveFrom = effectiveFrom
            self.effectiveTo = effectiveTo
            self.version = version
            self.updatedAt = updatedAt
            self.note = note
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.updatedBy = updatedBy
        }
    }
}
