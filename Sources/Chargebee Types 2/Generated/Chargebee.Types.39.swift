public import Chargebee_Types_1
public import JSON
public import JSON_Macros

extension Chargebee {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pc2MigrationItemPrice: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var pc2MigrationId: String
        public var pc2MigrationItemId: String
        public var isRecurring: Bool
        public var isPrimaryAttachedItem: Bool
        public var currencyCode: String
        public var isInvalidPc1Id: Bool
        public var status: Chargebee.Pc2MigrationItemPrice.Status
        public var createdAt: Int64
        public var refEntityId: String?
        public var pc1ItemType: Chargebee.Pc2MigrationItemPrice.Pc1ItemType?
        public var period: Int32?
        public var periodUnit: Chargebee.Pc2MigrationItemPrice.PeriodUnit?
        public var sanitizedPc1Id: String?
        public var description: String?
        public var metadata: String?

        public init(
            id: String,
            name: String,
            pc2MigrationId: String,
            pc2MigrationItemId: String,
            isRecurring: Bool,
            isPrimaryAttachedItem: Bool,
            currencyCode: String,
            isInvalidPc1Id: Bool,
            status: Chargebee.Pc2MigrationItemPrice.Status,
            createdAt: Int64,
            refEntityId: String? = nil,
            pc1ItemType: Chargebee.Pc2MigrationItemPrice.Pc1ItemType? = nil,
            period: Int32? = nil,
            periodUnit: Chargebee.Pc2MigrationItemPrice.PeriodUnit? = nil,
            sanitizedPc1Id: String? = nil,
            description: String? = nil,
            metadata: String? = nil
        ) {
            self.id = id
            self.name = name
            self.pc2MigrationId = pc2MigrationId
            self.pc2MigrationItemId = pc2MigrationItemId
            self.isRecurring = isRecurring
            self.isPrimaryAttachedItem = isPrimaryAttachedItem
            self.currencyCode = currencyCode
            self.isInvalidPc1Id = isInvalidPc1Id
            self.status = status
            self.createdAt = createdAt
            self.refEntityId = refEntityId
            self.pc1ItemType = pc1ItemType
            self.period = period
            self.periodUnit = periodUnit
            self.sanitizedPc1Id = sanitizedPc1Id
            self.description = description
            self.metadata = metadata
        }
    }
}

extension Chargebee.Pc2MigrationItemPrice.Pc1ItemType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "plan": .plan
            case "addon": .addon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plan: "plan"
        case .addon: "addon"
        case .other(let value): value
        }
    }
}

extension Chargebee.Pc2MigrationItemPrice.PeriodUnit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "day": .day
            case "week": .week
            case "month": .month
            case "year": .year
            case "not_applicable": .notApplicable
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
        case .notApplicable: "not_applicable"
        case .other(let value): value
        }
    }
}

extension Chargebee.Pc2MigrationItemPrice.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .completed: "completed"
        case .other(let value): value
        }
    }
}

extension Chargebee.Pc2MigrationItemPrice {
    public enum Pc1ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plan
        case addon
        case other(String)
    }
}

extension Chargebee.Pc2MigrationItemPrice {
    public enum PeriodUnit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case day
        case week
        case month
        case year
        case notApplicable
        case other(String)
    }
}

extension Chargebee.Pc2MigrationItemPrice {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case completed
        case other(String)
    }
}
