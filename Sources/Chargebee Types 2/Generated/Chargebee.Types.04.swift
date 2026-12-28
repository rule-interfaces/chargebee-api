public import Chargebee_Types_1
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionCreditRate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var meteredFeatureId: String
        public var creditUnitId: String
        public var subscriptionId: String
        public var unit: String?
        public var status: Chargebee.SubscriptionCreditRate.Status?
        public var conversionModel: Chargebee.SubscriptionCreditRate.ConversionModel?
        public var packageSize: JSON.Decimal?
        public var creditCost: JSON.Decimal?
        public var changeOption: Chargebee.SubscriptionCreditRate.ChangeOption?
        public var effectiveFrom: Int64?
        public var effectiveTo: Int64?
        public var version: Int64?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var note: String?
        public var createdBy: String?
        public var createdAt: Int64?
        public var updatedBy: String?
        public var isOverridden: Bool?
        public var creditRateVersion: Int64?
        public var versionStatus: Chargebee.SubscriptionCreditRate.VersionStatus?
        public var scheduledCreditRate: Chargebee.SubscriptionCreditRate.ScheduledCreditRate?
        public var scheduledOverride: Chargebee.SubscriptionCreditRate.ScheduledOverride?

        @inline(never)
        public init(
            id: String,
            meteredFeatureId: String,
            creditUnitId: String,
            subscriptionId: String,
            unit: String? = nil,
            status: Chargebee.SubscriptionCreditRate.Status? = nil,
            conversionModel: Chargebee.SubscriptionCreditRate.ConversionModel? = nil,
            packageSize: JSON.Decimal? = nil,
            creditCost: JSON.Decimal? = nil,
            changeOption: Chargebee.SubscriptionCreditRate.ChangeOption? = nil,
            effectiveFrom: Int64? = nil,
            effectiveTo: Int64? = nil,
            version: Int64? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            note: String? = nil,
            createdBy: String? = nil,
            createdAt: Int64? = nil,
            updatedBy: String? = nil,
            isOverridden: Bool? = nil,
            creditRateVersion: Int64? = nil,
            versionStatus: Chargebee.SubscriptionCreditRate.VersionStatus? = nil,
            scheduledCreditRate: Chargebee.SubscriptionCreditRate.ScheduledCreditRate? = nil,
            scheduledOverride: Chargebee.SubscriptionCreditRate.ScheduledOverride? = nil
        ) {
            self.id = id
            self.meteredFeatureId = meteredFeatureId
            self.creditUnitId = creditUnitId
            self.subscriptionId = subscriptionId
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
            self.isOverridden = isOverridden
            self.creditRateVersion = creditRateVersion
            self.versionStatus = versionStatus
            self.scheduledCreditRate = scheduledCreditRate
            self.scheduledOverride = scheduledOverride
        }
    }
}

extension Chargebee.SubscriptionCreditRate.Status {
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

extension Chargebee.SubscriptionCreditRate.ConversionModel {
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

extension Chargebee.SubscriptionCreditRate.ChangeOption {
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

extension Chargebee.SubscriptionCreditRate.VersionStatus {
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

extension Chargebee.SubscriptionCreditRate.ScheduledCreditRate.Status {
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

extension Chargebee.SubscriptionCreditRate.ScheduledCreditRate.ConversionModel {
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

extension Chargebee.SubscriptionCreditRate.ScheduledCreditRate.ChangeOption {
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

extension Chargebee.SubscriptionCreditRate.ScheduledCreditRate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}

extension Chargebee.SubscriptionCreditRate.ScheduledCreditRate {
    public enum ConversionModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unit
        case package
        case other(String)
    }
}

extension Chargebee.SubscriptionCreditRate.ScheduledCreditRate {
    public enum ChangeOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case grandfathered
        case endOfTerm
        case immediately
        case other(String)
    }
}

extension Chargebee.SubscriptionCreditRate.ScheduledOverride.ConversionModel {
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

extension Chargebee.SubscriptionCreditRate.ScheduledOverride {
    public enum ConversionModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unit
        case package
        case other(String)
    }
}

extension Chargebee.SubscriptionCreditRate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case archived
        case other(String)
    }
}

extension Chargebee.SubscriptionCreditRate {
    public enum ConversionModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unit
        case package
        case other(String)
    }
}

extension Chargebee.SubscriptionCreditRate {
    public enum ChangeOption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case grandfathered
        case endOfTerm
        case immediately
        case other(String)
    }
}

extension Chargebee.SubscriptionCreditRate {
    public enum VersionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case current
        case superseded
        case other(String)
    }
}

extension Chargebee.SubscriptionCreditRate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledCreditRate: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var meteredFeatureId: String
        public var creditUnitId: String
        public var unit: String?
        public var status: Chargebee.SubscriptionCreditRate.ScheduledCreditRate.Status?
        public var conversionModel: Chargebee.SubscriptionCreditRate.ScheduledCreditRate.ConversionModel?
        public var packageSize: JSON.Decimal?
        public var creditCost: JSON.Decimal?
        public var changeOption: Chargebee.SubscriptionCreditRate.ScheduledCreditRate.ChangeOption?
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
            status: Chargebee.SubscriptionCreditRate.ScheduledCreditRate.Status? = nil,
            conversionModel: Chargebee.SubscriptionCreditRate.ScheduledCreditRate.ConversionModel? = nil,
            packageSize: JSON.Decimal? = nil,
            creditCost: JSON.Decimal? = nil,
            changeOption: Chargebee.SubscriptionCreditRate.ScheduledCreditRate.ChangeOption? = nil,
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

extension Chargebee.SubscriptionCreditRate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledOverride: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var meteredFeatureId: String
        public var creditUnitId: String
        public var subscriptionId: String
        public var unit: String?
        public var conversionModel: Chargebee.SubscriptionCreditRate.ScheduledOverride.ConversionModel?
        public var packageSize: JSON.Decimal?
        public var creditCost: JSON.Decimal?
        public var effectiveFrom: Int64?
        public var version: Int64?
        public var updatedAt: Int64?
        public var note: String?
        public var createdBy: String?
        public var createdAt: Int64?
        public var updatedBy: String?
        public var deleted: Bool?
        public var creditRateVersion: Int64?

        public init(
            id: String,
            meteredFeatureId: String,
            creditUnitId: String,
            subscriptionId: String,
            unit: String? = nil,
            conversionModel: Chargebee.SubscriptionCreditRate.ScheduledOverride.ConversionModel? = nil,
            packageSize: JSON.Decimal? = nil,
            creditCost: JSON.Decimal? = nil,
            effectiveFrom: Int64? = nil,
            version: Int64? = nil,
            updatedAt: Int64? = nil,
            note: String? = nil,
            createdBy: String? = nil,
            createdAt: Int64? = nil,
            updatedBy: String? = nil,
            deleted: Bool? = nil,
            creditRateVersion: Int64? = nil
        ) {
            self.id = id
            self.meteredFeatureId = meteredFeatureId
            self.creditUnitId = creditUnitId
            self.subscriptionId = subscriptionId
            self.unit = unit
            self.conversionModel = conversionModel
            self.packageSize = packageSize
            self.creditCost = creditCost
            self.effectiveFrom = effectiveFrom
            self.version = version
            self.updatedAt = updatedAt
            self.note = note
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.updatedBy = updatedBy
            self.deleted = deleted
            self.creditRateVersion = creditRateVersion
        }
    }
}
