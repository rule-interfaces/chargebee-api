public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditRateOverride: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var meteredFeatureId: String
        public var creditUnitId: String
        public var subscriptionId: String
        public var unit: String?
        public var conversionModel: Chargebee.CreditRateOverride.ConversionModel?
        public var packageSize: JSON.Decimal?
        public var creditCost: JSON.Decimal?
        public var effectiveFrom: Int64?
        public var version: Int64?
        public var resourceVersion: Int64?
        public var updatedAt: Int64?
        public var note: String?
        public var createdBy: String?
        public var createdAt: Int64?
        public var updatedBy: String?
        public var deleted: Bool?
        public var creditRateVersion: Int64?
        public var versionStatus: Chargebee.CreditRateOverride.VersionStatus?
        public var scheduledOverride: Chargebee.CreditRateOverride.ScheduledOverride?

        public init(
            id: String,
            meteredFeatureId: String,
            creditUnitId: String,
            subscriptionId: String,
            unit: String? = nil,
            conversionModel: Chargebee.CreditRateOverride.ConversionModel? = nil,
            packageSize: JSON.Decimal? = nil,
            creditCost: JSON.Decimal? = nil,
            effectiveFrom: Int64? = nil,
            version: Int64? = nil,
            resourceVersion: Int64? = nil,
            updatedAt: Int64? = nil,
            note: String? = nil,
            createdBy: String? = nil,
            createdAt: Int64? = nil,
            updatedBy: String? = nil,
            deleted: Bool? = nil,
            creditRateVersion: Int64? = nil,
            versionStatus: Chargebee.CreditRateOverride.VersionStatus? = nil,
            scheduledOverride: Chargebee.CreditRateOverride.ScheduledOverride? = nil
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
            self.resourceVersion = resourceVersion
            self.updatedAt = updatedAt
            self.note = note
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.updatedBy = updatedBy
            self.deleted = deleted
            self.creditRateVersion = creditRateVersion
            self.versionStatus = versionStatus
            self.scheduledOverride = scheduledOverride
        }
    }
}

extension Chargebee.CreditRateOverride.ConversionModel {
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

extension Chargebee.CreditRateOverride.VersionStatus {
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

extension Chargebee.CreditRateOverride.ScheduledOverride.ConversionModel {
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

extension Chargebee.CreditRateOverride.ScheduledOverride {
    public enum ConversionModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unit
        case package
        case other(String)
    }
}

extension Chargebee.CreditRateOverride {
    public enum ConversionModel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unit
        case package
        case other(String)
    }
}

extension Chargebee.CreditRateOverride {
    public enum VersionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case scheduled
        case current
        case superseded
        case other(String)
    }
}

extension Chargebee.CreditRateOverride {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledOverride: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var meteredFeatureId: String
        public var creditUnitId: String
        public var subscriptionId: String
        public var unit: String?
        public var conversionModel: Chargebee.CreditRateOverride.ScheduledOverride.ConversionModel?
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
            conversionModel: Chargebee.CreditRateOverride.ScheduledOverride.ConversionModel? = nil,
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
